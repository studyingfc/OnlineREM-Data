# Data in the paper

This archive contains the data used in the paper. The estimation program is not included.

```text
.
├── README.md
├── data
│   ├── field
│   │   ├── field_rss.mat
│   │   └── Exp_Visualize_REM.m
│   └── simulation
│       ├── urban_multiple_emitters.mat
│       ├── rural_multiple_emitters.mat
│       ├── Urban Winprop XML File
│       │   ├── TEST_Multiple.xml
│       │   ├── Read_Exp.m
│       │   ├── Visualize_Dynamic_REM.m
│       │   ├── xml2struct.m
│       │   ├── deg2utm.m
│       │   └── utm2deg.m
│       └── Rural Winprop XML File
│           ├── Test_Multiple.xml
│           ├── Read_Exp.m
│           ├── Visualize_Dynamic_REM.m
│           ├── xml2struct.m
│           ├── deg2utm.m
│           └── utm2deg.m
```

## Simulation

Two radio-map files. Each stores the RSS field of a dynamic scene generated in WinProp.

| File | Scene in Table I | `tensorData` size |
| --- | --- | --- |
| `data/simulation/urban_multiple_emitters.mat` | Urban area | 101 × 101 × 61 |
| `data/simulation/rural_multiple_emitters.mat` | Mountainous area | 101 × 100 × 61 |

`tensorData(:, :, t)` is the RSS map at second `t`, in dBm. The first dimension is the row index and the second is the column index. There are 61 maps, one per second.

Both maps cover 1 km × 1 km at 10 m spacing. `Grids` is an N × 2 array of the planar coordinates of these grid points, in metres, with one row per point.

Each scene has three emitters. They fly straight at constant speed for 61 s, at 50 m above the ground, at 2 GHz, with transmit power 10 W. The receiver height is 1.5 m. The urban scene uses the dominant-path model. The mountainous scene uses the Longley–Rice model. Initial and final positions are given in Table I.

The files are the complete maps. The random sensor locations and the measurement noise used in Section V are drawn from these maps during an experiment. They are not stored in the files.

To view one simulation map in MATLAB:

```matlab
load('data/simulation/urban_multiple_emitters.mat')
imagesc(tensorData(:, :, 1))
axis image
colorbar
```

Replace `1` by another index from 1 to 61 to view another second. Use `rural_multiple_emitters.mat` for the mountainous scene.

### WinProp XML exports

`TEST_Multiple.xml` and `Test_Multiple.xml` are the original dynamic-field exports from Altair WinProp. Each file contains the receiver-grid RSS, the grid bounds and resolution, and the emitter coordinates, stored as one record per second.

To read an export, set the MATLAB folder to `data/simulation/Urban Winprop XML File` or `data/simulation/Rural Winprop XML File`, and run `Read_Exp.m` in that folder.

`Read_Exp.m` calls `Visualize_Dynamic_REM.m` on the XML file in the same folder. That function uses `xml2struct.m` to parse the XML. It then does four things:

1. It reads each time record and replaces the WinProp missing-sample mark `NC` by `0`.
2. It converts the record into one RSS matrix and stores the matrices in a cell array, one cell per second.
3. It reads the east and north limits and the grid resolution, and builds the coordinate vectors `XRange` and `YRange`.
4. It reads the coordinates of the emitters.

`Read_Exp.m` then shifts those coordinates to a local origin, replaces exact zeros by missing values, and fills the missing entries by nearest-neighbour interpolation. The resulting stack is the `tensorData` array saved in the `.mat` file for that scene. `deg2utm.m` and `utm2deg.m` convert between WGS84 latitude and longitude and UTM coordinates. They are used only for the area check at the end of `Read_Exp.m`. These two functions are by Rafael Palacios, Universidad Pontificia Comillas.

## Field experiment

`data/field/field_rss.mat` contains `TensorRSS`, of size 6 × 6 × 88.

`TensorRSS(row, column, t)` is the measured RSS, in dBm, at one sensor at second `t`.

The array has 6 rows and 6 columns, so 36 sensors. Adjacent sensors are 100 m apart. The array covers a 500 m × 500 m field. Row 1 and column 1 are at 0 m. Row 6 and column 6 are at 500 m. There are 88 time slots, one about every second, over an 88 s flight.

A UAV carried an omnidirectional L-band emitter with transmit power 40 dBm. It flew in a straight line at 10 m/s, at 30 m above the ground, and crossed the array diagonally. This file is the record of that flight.

The array does not provide a continuous radio map. In Section VI, NMSE is computed at sensors held out from training. Those splits are formed from this array during evaluation. They are not stored as a separate file. A picture drawn from all 36 sensors is only a visual reference.

To view the field record, in MATLAB run

```matlab
data/field/Exp_Visualize_REM.m
```

The script loads `field_rss.mat` from the same folder and draws `TensorRSS` with `slice`. The horizontal axes are position in metres. The vertical axis is time in seconds. The colour is RSS in dBm.
