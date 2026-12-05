struct InboundReading { var inboundGauge = 4; var inboundValue = 1{ willSet { print(newValue) } } }
