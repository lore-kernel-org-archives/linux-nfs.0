Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240855;
	b=Idp9Vtd+h6yqjLmDeIGdztLhn7FO1Jy/VfXkuJ7T9bQl/ROBYw8Oc+noByXfFtxjhZkh
	 BcPlSbKORF3UTAhHZ2cukek6YhNyfO89PoxEy177zAovqZHq5oniElg9HJwvp4tQp77ii
	 ev06nUSaqkc8O2uJCAQrct2tVWxHv0I+1ZGsi49DpNuyWah0A8xOV4Pzmw0+cQkjTcIk7
	 KMmXQ9XN48VSXbFUgXuVL7mp5wVxcASdSJu+qL1QZXWWmW3EBDoW9xEEzF0RpiGVda0wi
	 H8yf97MUW8fL3/Txq+Yrjs1j5mtJDHsN+zyi4CEHc2QoukOZeHd6MCR/tzc/gwR8isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GvD/FbbLsXVbdRKdBSK09cpD1RhwvvHfCCC/S5bFhxA=;
	b=4N6Nj5FbXrIFa58xyvRDEFShvRihbrGycCpnnL//Xg2LRD7XYNWBGvXa0Heche6mRZsc
	 jLrZaJlEub7kqzQC2KB0HaVvBLWKnDL7GzJhyVfvoMK5HwSqa350rl+8d9uqjv7xmdlRS
	 jJtQa1ZsdbPmpq5vpl5W2tdXmLFjsEhOCDkTTXMGa1ZedqGRZn/N00QZMOHHhRoA2nXuo
	 XmkrqlXXElN4uqkW+CKkySrN8O8YDskK8D7JLPyU3jtkYyfm5BtRldcrsX7EpTcFxT8+R
	 fpGWpIY8SD59DE0hSmz4HRLKpFbfARWipsn8eIng6LFN2IVG5UNUL1WcWcQ25VMsQCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6TkxakU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6740606A32F
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 19:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6TkxakU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B208B1F00899;
	Wed,  2 Dec 2026 19:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240855;
	bh=GvD/FbbLsXVbdRKdBSK09cpD1RhwvvHfCCC/S5bFhxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D6TkxakULVurx9mhrmPl/DXewgaXigp27aouaC2LbEUx+1kaw3WAaJ8W+JHY1SqRn
	 guFFuJSINLKzG+SVLxX/UJjvifWsEot6t9Hm6jQsSMJFTFk7r72NlgihrviXpIBQm5
	 OeZ+je0lQQINVSEFsLwlenMxwhi8+JAc1q5LJt9sYQ8IAAd0C9n1ZfYP07U2NhiLdM
	 rXR1sTMeyjhlpf3sH54yODPgWDyuoy/Rma/ihJ5IEzoOP8Y7Nxvt0/3AQ/o3OHaV/U
	 I6w9XeLyRcLPxMP9mXpwC4nBzyNFBVEhyohgUZwAkuthzlHb6CgbxOhl+tA9J0BPVC
	 5SennfZ7SnhIQ==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Yeonsu Jung <victorr0618@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] NFS: reject invalid decoded NFSACLs
Date: Wed,  2 Dec 2026 14:47:32 -0500
Message-ID: <179624084468.395544.5894018752549739430.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201043238.562-1-victorr0618@gmail.com>
References: <20261201043238.562-1-victorr0618@gmail.com>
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

On Tue, 01 Dec 2026 13:32:38 +0900, Yeonsu Jung wrote:
> posix_acl_from_nfsacl() sorts decoded NFSACL entries and removes the
> extra mask entry used by Solaris, but it does not validate the resulting
> POSIX ACL. A malicious NFS server can therefore return an ACL that ends
> in ACL_GROUP and lacks the required ACL_MASK and ACL_OTHER entries.
> 
> If that NFS mount is re-exported, NFSD can pass the invalid ACL to
> _posix_to_nfsv4_one(). Its group walk assumes that posix_acl_valid() has
> already succeeded, so it can read beyond the ACL and emit more than the
> 2 * a_count ACEs allocated by nfsd4_get_nfs4_acl(), causing a heap
> out-of-bounds write.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFS: reject invalid decoded NFSACLs
      commit: 0bd4a534769c56c249a43c813a9d77da06127ed5

--
Chuck Lever

