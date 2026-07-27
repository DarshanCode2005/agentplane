package inprocess_test

import (
	"testing"

	"github.com/agentplane/agentplane/internal/transport"
	"github.com/agentplane/agentplane/internal/transport/conformance"
	"github.com/agentplane/agentplane/internal/transport/inprocess"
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
