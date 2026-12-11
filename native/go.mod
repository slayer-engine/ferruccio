module github.com/slayer-engine/ferruccio/native

go 1.27.4

require (
	github.com/go-webgpu/goffi v0.6.8
	github.com/gogpu/gg v0.52.7
	github.com/gogpu/gogpu v0.54.1
	github.com/gogpu/gpucontext v0.31.3
	github.com/gogpu/gputypes v0.8.2
	github.com/gogpu/ui v0.1.55
	github.com/gogpu/wgpu v0.34.10
	github.com/janearc/libtheme-css v0.4.6
	github.com/janearc/puzzlemouth v0.1.7
	github.com/slayer-engine/assets/oakland v0.2.0
	github.com/slayer-engine/ferruccio v0.0.0-20261211095818-2b1cdea158a2
	github.com/slayer-engine/manufactory v0.2.0
	github.com/slayer-engine/ninjafilm v0.2.0
	github.com/slayer-engine/scrith v0.2.0
	github.com/slayer-engine/slayer v0.2.0
	go.uber.org/mock v0.6.0
	golang.org/x/image v0.46.0
	golang.org/x/sys v0.50.0
	gopkg.in/yaml.v3 v3.0.1
)

require (
	github.com/clipperhouse/displaywidth v0.11.0 // indirect
	github.com/clipperhouse/uax29/v2 v2.7.0 // indirect
	github.com/coregx/signals v0.1.1 // indirect
	github.com/go-webgpu/webgpu v0.5.5 // indirect
	github.com/gogpu/naga v0.21.5 // indirect
	github.com/inconshreveable/mousetrap v1.1.0 // indirect
	github.com/janearc/celestial v0.0.13 // indirect
	github.com/janearc/gophernology v0.0.2 // indirect
	github.com/lucasb-eyer/go-colorful v1.4.1 // indirect
	github.com/muesli/clusters v0.0.0-20200529215643-2700303c1762 // indirect
	github.com/muesli/gamut v0.3.1 // indirect
	github.com/muesli/kmeans v0.3.1 // indirect
	github.com/santhosh-tekuri/jsonschema/v6 v6.0.2 // indirect
	github.com/slayer-engine/typography v0.2.0 // indirect
	github.com/spf13/cobra v1.10.2 // indirect
	github.com/spf13/pflag v1.0.10 // indirect
	github.com/xrash/smetrics v0.0.0-20201216005158-039620a65673 // indirect
	go.etcd.io/bbolt v1.5.0 // indirect
	golang.org/x/crypto v0.59.0 // indirect
	golang.org/x/term v0.48.0 // indirect
	golang.org/x/text v0.44.0 // indirect
)

replace github.com/gogpu/gogpu => ./third_party/gogpu

replace github.com/slayer-engine/ferruccio => ..
