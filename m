Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745237;
	b=zTZyyPWyJeclr3RGKB3J6kceUwIO12d9ohP6as2C162TvvitiiKUFV9mJ+Ug6GK9MSFf
	 ICtNnnWx7K6On/A2VS4oZtK04cH6MeS94NFfLwYUaMIAKCIg2zf24rUU4g75mObdeop+P
	 G9MMped58HUr5Qv1UN+3ZihBcsvc8V5fDzXNKQ4opd/ADEOvnzC+xgP7jyIAH9P5g0GCP
	 z0ErmF6b9ALAVzS03tDSFp8aG/c973RMivOshsrw9DfX6eQUR2cEjCDd8C6Z19aC3GGt4
	 jPjUSX+i59YBe5gtYL/FZWaH5aDiAswJR6VziqBF1JSfVdZphcrDP65z7QAVmLYILXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+J62z/Jkz+3c01I4ACL/lqe9ScixoNQeZVKeniHWJmU=;
	b=iwfcNIIYada5D1RorKbfQjr3yOaW92rNgn008nMiIp2vzv544asYwrYdwPkQ+CO3i5O+
	 350meILpwddZmOrSHthc7hqOjfhdX2oChV3jwa3Ln1/SEky2l7KHmTHSXpvGZ+hVqkhzM
	 DPPops7O7mqoIpOiiQ/UXTrtrMczDpVRTt7Cc/3Re66mwftIuiKZnxd1d2DaoWgJQfsqt
	 SfopoWxa8vS8umayiZjsSfgz91YBZ1AxU7E1qXroRHM6mon4oUpeowPlOpE8wjvbzVYaE
	 tw8rqW5ZqiZUHMaY3TtnTrtZYlK+XKtVt39PZ+Taq5u/EqKATkPaUWc2HmDb9SBsnIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR2PIgoi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4939606A31D;
	Tue,  8 Dec 2026 15:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR2PIgoi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31B81F00936;
	Tue,  8 Dec 2026 15:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745236;
	bh=+J62z/Jkz+3c01I4ACL/lqe9ScixoNQeZVKeniHWJmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FR2PIgoicUXgYZKnijdpsL2r56HBQACvuGLNaqlBOm/k0zL5hcJxhlc5S/NJHmFbJ
	 IkuQNLMZlFcf0gtLnTxZbqGZlKlqKVd5+uRZGB3lELVDE9Dz2AEoBJJuBL0kNKkdCM
	 +qc75pOH6LrbIPl5DUSRlRP0/vvvX5Gux87w3QwVCX9IqCi4lWjh1IlOHC3Ayhetxb
	 W4D54Z4FkLke+E+VH5jNXaWmQuFdC7FwAJ/XFM0Oj+TtC0+R/X6rcYFSpftfj3Y/EF
	 yS1aaw8gBTcNmYvcgyQbzSiAw15VwxpLKjlR/IjA7w8Hl3rrRf+SglZi1lUEHIqa+d
	 jtsOrYHDjVrag==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yingjie Wang <x-professor@outlook.com>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] NFSD: reject negative thread counts in threads-set
Date: Tue,  8 Dec 2026 10:53:51 -0500
Message-ID: <179674522216.351886.8623575308206546433.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208075517.3737397-1-x-professor@outlook.com>
References: <20261208075517.3737397-1-x-professor@outlook.com>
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
Content-Transfer-Encoding: 8bit

On Tue, 08 Dec 2026 07:55:20 +0000, Yingjie Wang wrote:
> NFSD_A_SERVER_THREADS is a u32, but nfsd_nl_threads_set_doit() stores
> each value in an int array that is then passed to nfsd_svc(). A value
> above INT_MAX becomes a negative thread count. The /proc/fs/nfsd/threads
> and pool_threads interfaces reject negative counts, but the netlink
> command has accepted them since it was added.
> 
> Since commit 2c01f0cf324b ("sunrpc: remove special handling of NULL pool
> from svc_start/stop_kthreads()"), svc_stop_kthreads() no longer checks
> that the pool has a thread to stop. On a server with a single pool, if
> threads-set is sent with 0xffffffff and min-threads is zero (the
> default), svc_set_pool_threads() computes a delta of
> -(sp_nrthreads + 1). svc_stop_kthreads() stops every thread in the pool
> and then waits in TASK_IDLE for one more victim that does not exist.
> The caller never returns and keeps holding the per-net nfsd_mutex, so
> the server is left with no threads and later commands such as
> threads-get in that network namespace block as well:
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: reject negative thread counts in threads-set
      commit: 292c84e14099d9e7af809b78f793133dd30f525e

--
Chuck Lever <cel@kernel.org>
