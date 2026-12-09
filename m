Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839347;
	b=xBXmZmd5bPTMlFqU461WQr7MNYzbC34Tlgpjl1HkQ5OwdVXQFSukxceX9B2yhxtGKtM8
	 kF0AXwMGHkBLL0fwNZ47EtNbya6afxL/EjPS4onXjD1auvS3s1iFgnV0/nIXPovbtpIw2
	 srBqLghfmDNZc6KX7sHeqc4XGFdrZ3Fs+s4GazXJFym853v3UbF+e1lxVp1Dbsizybw3+
	 0/OugndGI4bybbwUR3jByboj81VGxZBsE0AhBjflA0Zmq3V6emZT/kW7EKIO5awv0vXWd
	 2e4Jg6owBge+CqFN/dFco3OeXrc6ZreUEz2EkZRhtaA/Ti4vj8eyjBLFS9rykETnW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hjPHWR2q0xHZ7zXWydeBfmmjigXBIDRtjNgayJ09W/o=;
	b=C855o7lfsc4mnuF+TVMSZTxSJxev9zkFdT/uuDYp2tV5ZqW6ZFjzShrlpxIwWPKC6r6i
	 qSswHoWVH0b1h1LX7O5i6wy3DM9WtoyUfC3kujCnfAvlT/OGMIiiXgHiTe5JIKK/GdJge
	 oJN+FOaemJkoZPmHz4Q2x1gsmeQi0R0lfFEAkDMWcRs08CU5u7nt5l0iiP9r93Dq+r/YO
	 QeMdvUg9FmgYHCgOMdcN0TU4yM6nii99ynn1+uanGJshYjrNG99Q0k1NTeyllpi2xqecn
	 jGld7ZJvTIGXDQAuAnpoRkF6plZQ6mzB4gk81/TaI3RbJa5ZFV2U9/JvQm7klRKsjuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdGLfDF7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACA8606A31A;
	Wed,  9 Dec 2026 18:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdGLfDF7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80EAC1F00A04;
	Wed,  9 Dec 2026 18:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839347;
	bh=hjPHWR2q0xHZ7zXWydeBfmmjigXBIDRtjNgayJ09W/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RdGLfDF7zMcTlQmdmbcszcCqzQByZ3jQu8x1rYaU7ZX5YgRQzTM/7sKqnpyvXhwU8
	 ugJjW2wyT0Cqyasg7P5h5Qli7f8N4MXW0JmtjRflbH1IpZAjeWU9g1Vyt/as45i+ul
	 k0qfMpQp9ZbLuBuBSpdK9a67gafVxOoMJPjsd2oKkLZZTXHxOg1Nu5LV9Wb+FskPsa
	 RethsR6JY3uE4x6YyKsMD48gAg5+R0Yuof2lzbUjJ/VKjDPnS/iFTMAuCopRBNt3Mg
	 qokMBfotzjRQYSkSo7wxvJw3lUkQRymLlg9k3qA0RltbeUNDYigmp7LUFDwVHSt4nH
	 wm50XTzPQILZA==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Jiwoong Wi <dwdnlzj@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] nfsd: commit XDR scratch data in NFSv4.0 replay replies
Date: Wed,  9 Dec 2026 13:02:23 -0500
Message-ID: <179683933742.633029.9108109506595084097.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209053555.91329-1-dwdnlzj@gmail.com>
References: <20261209053555.91329-1-dwdnlzj@gmail.com>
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

On Wed, 09 Dec 2026 14:35:55 +0900, Jiwoong Wi wrote:
> NFSv4.0 stateowner replay calls nfsd4_encode_replay() directly, bypassing
> the xdr_commit_encode() in nfsd4_encode_operation(). When a cached result
> crosses the response head/page boundary, the XDR stream uses scratch
> space for the head fragment. Without a commit, the wire reply can
> contain stale data from an earlier response.
> 
> A targeted test on an unpatched kernel disclosed a 1,052-byte fragment
> of a previous reply through an NFSv4.0 LOCK replay. In a separate
> two-boot, matched-build QEMU test, a leaked kernel-image pointer
> revealed the KASLR base.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: commit XDR scratch data in NFSv4.0 replay replies
      commit: ee9ca9e375fd430628e061090b43a378bcd7ff42

--
Chuck Lever <cel@kernel.org>
