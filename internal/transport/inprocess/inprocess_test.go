package inprocess_test

import (
	"testing"

	"github.com/DarshanCode2005/agentplane/internal/transport"
	"github.com/DarshanCode2005/agentplane/internal/transport/conformance"
	"github.com/DarshanCode2005/agentplane/internal/transport/inprocess"
)

func TestInMemoryJobQueue(t *testing.T) {
	conformance.RunJobQueueSuite(t, func() transport.JobQueue {
		return inprocess.NewQueue()
	})
}

func TestInMemoryEventBroker(t *testing.T) {
	conformance.RunEventBrokerSuite(t, func() transport.EventBroker {
		return inprocess.NewBroker()
	})
}

func TestInMemoryCancelBroker(t *testing.T) {
	conformance.RunCancelBrokerSuite(t, func() transport.CancelBroker {
		return inprocess.NewCancelBus()
	})
}
