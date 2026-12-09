Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827626;
	b=YrpRFX2Wp6yA69qvvJUROviOSbVZIR8i9EBNfGK8UwCcRarY8RCWVEa3sXc8x2PMyv2j
	 0vSug7ByIbvplGWi3Q+Ihfaof5ZqeMXCN0ojmVDNA/NLIrSx+T9hs2gC/EExjmPC6U4sY
	 vCy2wljS0BiZfhqem6qbw8mMenlIjbtiCWUZl1Xr2PThhblbhgBOLDfaBRRA5Q7S+v/lS
	 yPyIkE9wtgZ9LICh9f+A+iDjoEHovG0ZzcUkU9XVVCh5T+uWrT6QN9eVET5MSA+TosRaD
	 EwI4JsJumgX0g1Z1u+gx9RNkWik/gcxMZ+CzMzGUr6qvWej1aM57PxGQCrUu3Sqz6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827626;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=zllmyLuf3s+nNjVpLijnOuIxLclgj6PyAvDXI4C36T8=;
	b=2lTDB587EJdb/oXb1QRSMZ0pRyUZA4R8eQvSRc9p8rX6Cl9srmvaunQYuvWsbBVhyguF
	 uMqJTZ7wYhBNkTUbs9Fb81ixZp9fh4EFLUeNigfqnV59pObxJ6nD0soFKj8nrPOUM9lcB
	 EQqG3EJe/iJEH/Uonxk143ktiV64oD8oV2EJkaMOfpRD5IMjt3czMqzLNx7XXm0DRwZWe
	 +e27gqSiLjdmgZEaDfANma3J2DEweaPzElc3pDeM5Im7CdJ/t33r+NrmsppehpEQ+92j6
	 2beyE1yonXLWxeBb0j8Ctdg+jRt/FFhjUKENoIUhBSp2b7Fs51nTOAg9EmbER0lrMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aGirZ/HA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566DD606A31D;
	Wed,  9 Dec 2026 14:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGirZ/HA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1293B1F0092B;
	Wed,  9 Dec 2026 14:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827626;
	bh=zllmyLuf3s+nNjVpLijnOuIxLclgj6PyAvDXI4C36T8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aGirZ/HAxNNjwNb7v/4VlioAP4jP/DRWmWnJL/OhPtimOuraHQaAlgLvIjYd7yuas
	 GAsf1b0q6aHMwntGty0BCN4ciabV5aDBaXAxde+C8zg6/06gHDv38WKtxZewskWH38
	 MFupZXvSrbwp1oCWhXbu1mIpQHELsG50LB2NGysif0dCw3FxEiD+FaxVXi7BysACX8
	 YsaeUbxLg6LpVOaN0UZwsO2PvuRyOGIw6ZTGffdhE0xgJNHmQSkeI72vcu9+w4EUOT
	 nDS9Ojdr7A67i3jogxKGqLcsVdPRft1UwHgq09YZs3zQv7G7W7nkZAV0eCd8d/QuJb
	 VO21o9hqBQMig==
Message-ID: <da5c8e0939d3faea3c6a415f7d61a1977f8a4b1a.camel@kernel.org>
Subject: Re: [PATCH] nfs4: only remove switch members in
 nfs4_test_session_trunk
From: Trond Myklebust <trondmy@kernel.org>
To: Qing Ming <a0yami@mailbox.org>, anna@kernel.org
Cc: olga.kornievskaia@gmail.com, linux-nfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 09:47:03 -0500
In-Reply-To: <20261208132521.1098556-1-a0yami@mailbox.org>
References: <20261208132521.1098556-1-a0yami@mailbox.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 21:25 +0800, Qing Ming wrote:
> A malicious or compromised NFSv4.1 pNFS flexfile server can serve
> layouts that name 2 data server devices with overlapping but
> non-identical address sets.=C2=A0 The client creates 2 nfs4_pnfs_ds
> objects
> for them, both resolve to the same nfs_client, and the 2 connection
> flows race in rpc_clnt_add_xprt() to add a transport for the same
> address.

Sorry, but 'malicious or compromised server' is not a threat that
clients can defend against.
If this is an issue that can be met when using an ordinary server and
that should be fixed on the client regardless, then please reformulate
your commit log entry.

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
