Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018724;
	b=3sa2/guUUkxRiCwxShvVpUkKuj3lcb9Hcv6G4G82lnryKhszKPr1FyQk/KseVAvMxpMl
	 tNMBkFAPwpulV8QDEy1FUrl5ArZjGEzGlpltn5NgT05P/r1Bk95VnodXFBLlMXdIGn2bB
	 rDWdMILybfS2CfDgao/N+98VtMfiS+LbXPpbMXI5uvIpuLcI0ROf3RVBZK+fxbG5+bQS3
	 c2uUxO+fjgmVLeBvs14rglg4z2tekfplDDLXOHEmQNL1yV6QCxIvMEUH+DXTvfSRsBymz
	 QhDgeI0eaVhyBCwdujFREmwUtJk/XfGL10MHUq1Hcjd6pKXXdfZ7pgjGzqB5lAlE/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9EzSyOvZWV2Js/8FagJTVfKPZOrz1RzpJTwDk9y4Xsw=;
	b=N/1bmyF5zcQr1aRS/Vy6n1Dtlk8HxVBL4S/hfHc/cETabl3S3ztPj8o5zOEAljj/Kt+F
	 kUZlvD3EH5WeDOBmqnFU53mmDSaKJbIt3A+0U696Vm6ZOIbXOFltcjRoFSH7d/pWciv/Z
	 G/BCuR1q+tkylyHghO+kteQph0s4XUmt7XgxL0+MolWqAyR9lCuQC9+Vz8Fg890xmt2nH
	 U0yXi6bBQS0Ni/GUoDwoXnvtzyi9ovFGix3hC8YJz4NIUz9etEnZz0JtEaiQLd9f3RWxI
	 baETEw0PlRWAwJHMUPdqOxTXFpuI2C/ojnz0xZZ+thFkiLbCSQEjDPIwzpyt2cfmk7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Q8tKx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED22606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 19:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Q8tKx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309951F01562;
	Fri, 11 Dec 2026 19:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018723;
	bh=9EzSyOvZWV2Js/8FagJTVfKPZOrz1RzpJTwDk9y4Xsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z4Q8tKx0KdcASD6TAsXKN4NmI0wUmVa/OGr3hX5KoLDDPtdgKfpk6Rg9pPDAx+Q+R
	 jNhgk2vE9IgUuT2foyauBgSUOOcvUHs4w4FB/cAho8L3L4lCJQ/mWZSojDeZFPDC5U
	 86slnnejZmp4hjZGu4oliuHxAix5Vm7OlwA4fIuZiUpx/D2wQOn9axJXUIEkEkEDTG
	 r0MyggPr5pwIIP1E7ITcvT/p6WNHE61tikKD0Dj9Bs8bxvqdL/GKEQAbo9/iWp5x9L
	 dER0LXbVshieecTTktEmli06YGsoL78fOZhoGa8PApJBflJnTVbnwRjmzhEobMxN06
	 DkFM/KD0wx01Q==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFSD: Leave room for a third bitmap word in (N)VERIFY
Date: Fri, 11 Dec 2026 14:51:59 -0500
Message-ID: <179701858281.1130505.12706272794644251769.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211183536.D6EDEC92FA@bambi.snowrabbit.org>
References: <20261211183536.D6EDEC92FA@bambi.snowrabbit.org>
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

On Sat, 12 Dec 2026 03:35:36 +0900, Showta Ishizaki wrote:
> _nfsd4_verify() sizes the buffer it encodes the current attributes
> into for a two-word bitmap.  nfsd4_encode_bitmap4() writes three words
> whenever an attribute in word 2 is asked for, so the encode runs out
> of space, nfserr_resource is taken to mean the values differ, and a
> VERIFY of any word 2 attribute returns NFS4ERR_NOT_SAME and an NVERIFY
> NFS4_OK, whatever the value.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Leave room for a third bitmap word in (N)VERIFY
      commit: 1275e3bd2c6b597c95900507657d12d86065c832

--
Chuck Lever <cel@kernel.org>
