Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611915;
	b=SemadTkv0rVlkiV4rl1HEZzfFnjg2qtvki3yFKfZ1Nvihy+sK2bQtwsfYv1O1yPborU3
	 vJ6B44eTpwDxDrzLvkZ+5LXVnu70zHEo+pqg2Qysd1HpKJzu7Hz0dtG8u5nDfL2y30bfX
	 pqXf2vVmWYT/fGqAJ4i2eIRg239YBxNZSvrsT/F+PCNE+/6oEXADNacpF4VzfquhUWgkv
	 RIKhrpD4P1xJfDCNmfKfb4JrxLLJAlQ+lCifpJ+LxFrxylzhrQ5AzwkOVLgf2m9KyzPQf
	 VdH5PuqFvxWG/642+StKWjZKjINtejGLeeX00L1kZvlWS7FUPuWmf6yfk4M1RzhQZ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AHxumuIQ81siMjVMm8T6nk+tcMjiGukJ+IK4rtcCNA0=;
	b=UHCIiSLyDDiTtltpFssWKo8MOReCVrKt60EZBjnFbV6YgRIjl2eBlxEMJ5KxgISWTRbB
	 GCYUIBYQ1B/MiCcou7memkiHHHLbuXAVdq+MOPXSb6J3W15lOlcnVxRmWcxj8YAWOcefY
	 wu7L0rXlvh/MWn7PvQRt2GDVf9AAJ6yEv/TxQQ2seYvZ77KAh5Elvs3RXkhpdd16T/ZPb
	 ZihGMD72+i8r2Aa4Zl+8159x0sVRpE3HGJ+cS43OKmO1fFo1TIkygPTaTR55Wb6XmUMTW
	 g8W2AFTXmOCCHq/bxsCjaBUkntzGVGLCiOC7bZfAycRrHJm2d9NIBDW1s6hMN7YJi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atG1Tuc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62786606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 16:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atG1Tuc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DBA01F000DD;
	Fri, 18 Dec 2026 16:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611915;
	bh=AHxumuIQ81siMjVMm8T6nk+tcMjiGukJ+IK4rtcCNA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=atG1Tuc9k0Q//vY5EvQIkm84lAnP4ilrxSSaZZ0lQ+YOgdxs+w4viV6RhqQqe9QV3
	 sTC7qf20hWzagtZRZcLBPCsFQdGSIw7i9HXwFHcVHbqkqIzsJe/PUHF1HfW9PPZapi
	 coNW6o865wvw23Gart30/3GL4n9rK9NjgXdwlDy4sbq3z66c+nTgHa/jJpdvvOOu9K
	 9X6rz/SNbPDB0FVs6jSVWMx+MCGjWgim+2iD7GjSrWNDwNUgI8clHlMuyKpESCWNsh
	 p9NvXQ25m54pOlLmXhR6yE9tD5d8v0pet704Sm2DTGoAOaDX8ulYlecgGgD0MST6zy
	 8zqxpc5hGX4wg==
From: Chuck Lever <cel@kernel.org>
To: jlayton@kernel.org,
	Scott Mayhew <smayhew@redhat.com>
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfsd: drop the export reference when moving a stateid to the close_lru
Date: Fri, 18 Dec 2026 11:38:31 -0500
Message-ID: <179761190427.487207.15681513398764799602.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218005456.3010179-1-smayhew@redhat.com>
References: <20261218005456.3010179-1-smayhew@redhat.com>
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

On Thu, 17 Dec 2026 19:54:56 -0500, Scott Mayhew wrote:
> Commit ba0cde5dc81d ("NFSD: Track svc_export in nfs4_stid") made every
> stateid hold a reference on the svc_export it was acquired through,
> released in nfs4_put_stid().
> 
> For NFSv4.0, nfsd4_close() does not free the closed open stateid.
> move_to_close_lru() parks it as the openowner's oo_last_closed_stid on
> nn->close_lru so a CLOSE replay can be answered, and the laundromat
> reaps it only after a lease period.  move_to_close_lru() releases the
> file access and the sc_file reference, but it keeps sc_export.  The
> export's ex_path pins the exported vfsmount, so unmounting the exported
> filesystem fails with EBUSY for up to a lease period after the last
> v4.0 client closes its files, even after the client has unmounted and
> the path has been unexported.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: drop the export reference when moving a stateid to the close_lru
      commit: 773930dc23d5d711d625209d9232259c85209b53

--
Chuck Lever <cel@kernel.org>
