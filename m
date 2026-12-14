Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259673;
	b=w9+m57ITo/Npdyj/YwZxGDNWTwFeMAye5Kmgb1uyqR8/uJawL5E4we8QMJzqXbeHVVFs
	 2MPn26P/GSb5zhoRDtKzixfjLipT6eg+b3ogUydOAxxJLXlbOCaem9RsN6AfwDTi0DiU5
	 OVsE+RPztdzstdWxIh1AD2Z5LJ6NQiJ5wiGqoDOSqFOGao1uDTRt4RF8p2XHZ7HgnFK4E
	 H8zsj20dZ9U+sEFHJA8B2cVtkL20/eyTmBEHZYRhT70vNNjHcoHMtuT8alaj5ayF4vq2j
	 d6Q8vBOPwLTz5lBztn1UDODQqiLtcRrqCww6hGG0t8iN1hTNhw24q+RQHILPJLJwuhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fur91hMbnsN6fAUNnyZV9dvctwebbFAJhkGvwAaNZHs=;
	b=eMLAbj2PrKuFdtWB3TUNwLe3Po3m3u23+mGNOzP/qeP+bTJbLO53idbCfuFeH3YBF1fD
	 MpV1omP1UQYXO/gol5xx6CEJmiZXxpNTSPSlAihDn3nOUpq5LNnTEWb7ygyFtU1pN9+6/
	 ZJYgMedun9KZASXa6n76x5dO3RbZJuRct5P5Q0hF0zGHLS8aOI9RK/IuqFm9xyYXcnuhy
	 GfH0DMN5fJYrnuSoSodMkx9/BS24O2ehOM2wyxm29FLva6Ub5rIpPMjbybWNvSwtH6Mwk
	 6Tbno5t0pfoIBLx275EBOuaNOYXpd8d28yo8QzAwEYzkkD1/LUpFaARbZaKzyN1LH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aADZwvuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774D7606B899;
	Mon, 14 Dec 2026 14:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aADZwvuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57DE01F00936;
	Mon, 14 Dec 2026 14:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259673;
	bh=Fur91hMbnsN6fAUNnyZV9dvctwebbFAJhkGvwAaNZHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aADZwvuNe1ResTABtXqNUPO/gkUPhQH/EzBLq2Du+w5IZhvISIQm7yqeB8wzXQYSG
	 eOcJkFfxieKJvRoZmOA7kH5HX5KeN+Hty3nTuS4qbw86UHbXrQb/n9ZcHhu/dtLg83
	 BKAmeuZ08oDec4q/36rgonskYq9VwYYvXJFZG8BoR8FY6T9EvOhbUTMQm9tc2kgox/
	 6EBjulPozG0pS+neTMkN41Kahb/d4cAlrOu27NvL5Cd6ACB4d3BPJ6B3Z57iN5cRim
	 nbSujxpj7BuqVdEocYyODUf5lp9UhFQkuDJDt2eUO8I2wFAdT28SOJT+zSSgF93wsM
	 nT4VWmu2CDXoA==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	VeroFess <coderzeng@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] NFSD: Fix nfs module refcount leak in nfsd4_interssc_connect()
Date: Mon, 14 Dec 2026 09:47:49 -0500
Message-ID: <179725966113.1007303.17651377180803987962.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214104016.215453-1-coderzeng@gmail.com>
References: <20261214104016.215453-1-coderzeng@gmail.com>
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

On Mon, 14 Dec 2026 18:40:16 +0800, VeroFess wrote:
> nfsd4_interssc_connect() calls get_fs_type("nfs") before allocating
> dev_name, running nfsd4_ssc_setup_dul(), and checking for an existing
> (*nsui)->nsui_vfsmount. Only the vfs_kern_mount() branch drops
> type->owner with module_put(). If dev_name allocation fails, if
> nfsd4_ssc_setup_dul() returns an error, or if (*nsui)->nsui_vfsmount
> is already populated on a repeat inter-server COPY from the same source
> server, the function returns without releasing the nfs module
> reference.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Fix nfs module refcount leak in nfsd4_interssc_connect()
      commit: b333863075709f5f14764c4cbd580a6873f74619

--
Chuck Lever <cel@kernel.org>
