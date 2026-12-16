Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453163;
	b=zFv0KJIkP9gDFuYnxQa03QwcGOPNUyY3Q3N4b/QzYSACLy1P03iYBWXYp3jUhYm8ZSyd
	 N20kpwMXyWUiYlWQj9s3LHlzyAVPVaP6LKqSxNzgABe2SsZ3fpUrMrc2JqbEHYSrWoM0N
	 GzrFE0rcZh1YnAZV/wC3UfOvUz5VItE//e4CWCNEgoqdpF1gCWyx/dZ7jn0+puhVQjrNw
	 eh7lW5VMwC+d2bXd38mWXs591BaK05DZg2ogyyMOYGVvTrtZzDvnIRC5tX/Pp2wPE/UGY
	 cUCKHeCoEsjZv19zgN5YlUOvc5n6lhuqcancHwmboCU5DfxWyNR+7WxejW30qWphbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453163;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qNQobbGEBFJBVLrtrAbNw54klDcw6a5fDsYaMbDv1wU=;
	b=vZ9yp4JzfFXWCpuG0uAtpXkgl4DSFBsp28NrW5GNLpktWOlC/ZLtOo6BnzFQ0wQj1skg
	 Mf0Oz/b88Omw3GPgjBNpOrWCISBS+wzl7dGoSPJQlm2kbJ18DqGjR+6StrXX+TD5CnY//
	 itC/60jZgyKCzWZ9bBqLUCQD+IGtOZoQuNJR9NTnON7X4sEC2jIhZC/k0QFBT7+mUh0lo
	 7UiLlc4LEHKI0qseJcJwrEO2dKFSBtZocHhQ+x999B7+14UdIwMgu7jatKZNOD/YRwS0i
	 az7aFaJhHOV3RsoWlgFdwJL0Y4660oWKAPNAhr3tWXutORUdfmQtRWVun3wq0RckSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtsjIvYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D20606A683;
	Wed, 16 Dec 2026 20:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtsjIvYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA46F1F00936;
	Wed, 16 Dec 2026 20:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453163;
	bh=qNQobbGEBFJBVLrtrAbNw54klDcw6a5fDsYaMbDv1wU=;
	h=From:Subject:Date:To:Cc;
	b=ZtsjIvYBvoWz0YLGPrQocZ8uk+kL5vxycrUPRNFeqRSgUPk0ZiRUTUq8QhWB4Za9N
	 YHXO0ZnWbvu2afcqqJqitW65/ZhetBPY/Hqp1MBWxRj1l8aaAYmQyhwY2Ls1UF1x9j
	 73VRsh9vgOq48ioB2YPIkqQFTW194FckxHW2RS7FRczAUVh2380Qihj9Ei1V1Qr4Di
	 AhJZe93QFCJht5fma/UA96xviKPAJ6OpS3a8XlkL3oRbaE/9PXPYLWpxDZkoHbBL7V
	 bly1Aga+U9il6GoeQLhpbAjsv7ndpt902bOQY3VXZQ5zZybGqj+ayIwor92Jgr5Pl6
	 VbXf1/6y129UA==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/7] nfsd: a pile of bugfixes
Date: Wed, 16 Dec 2026 15:32:15 -0500
Message-Id: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQpAQBQF0K287rcpMxg1W5EPcfFKaEYo2btyF
 nAeJEZlQpAHkacm3VYEsZmgn7t1otEBQeBy562zlRm4cDqSuQ5DX7uShS8tO2SCPXLU+8+a9n0
 /M0Y8B1wAAAA=
X-Change-ID: 20261215-delegts-wt-e6724e3641ea
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3391; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=PP149t/Rs+RVBFI20K2homv8CAr4AxEhtkNseDgLKIQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIvVibzEnXViCUK2Lom0yppmiJOINqepzHsp21
 1qfiuBsz9+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayL1YgAKCRAADmhBGVaC
 FQfeEAC05xr1/h8C3ZEamTP/akaWcaXrB3NfUm3AeVJvm0DgPrlZMzj/++Uq3R/BkSHTWTewkYE
 nLR9kQqOjFs+otOrT4fIgh9bQOgTWgEGn5QA/NttdEP6KukgOc1HpURSbmoPyj/q2flZw5wXk4b
 GhMmcJW5Hx3453sN+Yt1rWedOyM7w0KANq4fQdshqvioQpPJ0Upw5vVpnoD7iha6G9fqMOW5G2j
 qqwWGJ+jj7NKhVvuq1F0U+vv/M8drtNo7qt/UaT5gQQU9TM/F8XurxCr3Yo63YKW1d/w7uVA+B7
 bZR3hIkZCU+sTScfcK14bzC5IeNyn2P5r5kZ63MDlOk1lmKiOu84tCAp6WkpdYJPSfhBPKB68j8
 +W9I7HVvw+Ba+gZSVMqOUDG+V2MqiM/BWx6Ta1/7EFI9PHTzK2azVll+TwFiuYpWqHJsCPPjD0W
 P3Am3hyDaBYugJto9dHdaVLAE0rJ2O/3/SRp2ecwKzWvFkx0bG1tX+ePfvN9HmdY/Bmg6EUBLFu
 zVddcymkDGDdD7SSanZfPCq+WaddswDM/d8/Cankj3DT2ZgeG3d/mdqN0q7UkiV6l36uL6HKkVT
 5vopjCFhQUcZBkm3rPk0LhM7sFNhXaFzQ1hzEPZyp96//gxmZFH2wYkt8zgl+n4XJWDPyLQJjD5
 lL7BTBYjOMbS0dg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Most of these fix bugs in delegated timestamps that turned up in testing
and patch review. I looked at reworking that code so that it doesn't use
FMODE_NOCMTIME, but I think we're stuck with it. These fix the existing
approach instead. Two of them fix bugs elsewhere that turned up along
the way, and I also added a selftest for some server-specific behavior
that is not defined by the spec.

- Don't requeue a callback that rpc_call_async() has released: when
  rpc_call_async() can't allocate a task, the callback has already been
  released, but nfsd requeues it anyway. The rerun can use a freed
  delegation. The CB_NULL probe drops the client's inflight count twice
  the same way.

- Do I/O under a delegation stateid through the delegation's file: with
  OPEN_XOR_DELEGATION there is no open stateid, so each READ and WRITE
  under the delegation stateid opened a new file, without
  FMODE_NOCMTIME. The holder's flushed WRITEs moved mtime, and the
  holder's time moved it back on DELEGRETURN.

- Publish complete CB_GETATTR samples by generation: a GETATTR waiter
  could mix two CB_GETATTR replies, use a stale status when the callback
  never ran, or compare a change attribute that the reply left out.

- Ignore a stale holder time after the holder's plain time set: a
  CB_GETATTR reply that races a backward "touch -d" by the holder could
  undo it.

- Count a timestamp delegation the holder wrote through as modified:
  after the holder flushed a same-size overwrite and kept the
  delegation, other clients kept seeing the change attribute from grant.

- Don't wait for a frozen filesystem when unlocking it: unlock_filesystem
  and NFSD_CMD_UNLOCK_EXPORT could block until the thaw, holding
  nfsd_mutex, when revoking state dropped the last reference to an
  unlinked file. They now return -EBUSY.

- A selftest that checks timestamp delegations as a local process on the
  server sees them.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
Jeff Layton (7):
      nfsd: don't wait for a frozen filesystem when unlocking it
      nfsd: don't requeue a callback that rpc_call_async() has released
      nfsd: do I/O under a delegation stateid through the delegation's file
      nfsd: publish complete CB_GETATTR samples by generation
      nfsd: ignore a stale holder time after the holder's plain time set
      nfsd: count a timestamp delegation the holder wrote through as modified
      selftests/nfsd: test timestamp delegations as a local process sees them

 fs/nfsd/filecache.c                              |  18 +-
 fs/nfsd/filecache.h                              |   2 +-
 fs/nfsd/nfs4callback.c                           |  45 ++-
 fs/nfsd/nfs4proc.c                               |  68 +++-
 fs/nfsd/nfs4state.c                              | 437 ++++++++++++++++++++---
 fs/nfsd/nfsctl.c                                 |  38 +-
 fs/nfsd/state.h                                  |  65 +++-
 tools/testing/selftests/nfsd/Makefile            |   3 +
 tools/testing/selftests/nfsd/config              |   5 +
 tools/testing/selftests/nfsd/nfsd_deleg_times.sh | 299 ++++++++++++++++
 10 files changed, 896 insertions(+), 84 deletions(-)
---
base-commit: 70b4a5412c602c818fd56003d094a852d819a629
change-id: 20261215-delegts-wt-e6724e3641ea

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

