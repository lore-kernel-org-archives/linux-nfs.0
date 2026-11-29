Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914895;
	b=zATCPM82CGC38ALQZOU4zQ1HLFGjHutCohJyuIS/ztyDB+OHLcs3uxGIljzkXhk9hwBQ
	 E4zwNulgB6lo88ZDqqYMkZPCmyckzsrGntjK8fVXC0XASomAbu0tiCxegr33gOzY6wfk1
	 214ggm0OrcaB0aNUelDFeQL4mx0SuE+koAsWGHxuZa4E7rK97sY9P+GHF6EWY0gKqk61u
	 7OmZn1eTdUWwwi9iYhAyfDpKUtWl9vq9typyG+xXVkSMApIAaPV0QzqS5ecvLK4PS/Omj
	 0lzEFCnvrAz29EC7d2hjBDpy9ntKJeFHJA5nx4xMIH5LD2JiFWLcsuXmicOGh18/jcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914895;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nndlq7YxBVlw72Pn87TNncM6B9bMni+PXv2U8Oq9p/w=;
	b=L45DU9fnF3lAsvn1VlZQ8cvCNf4wQcgn1sD40/GkL1PxjZA/8o8kmcj5J5bSGEZaU3HU
	 KHvrVNo00D5k4O1JbMfea5B4TBFG3/Wdzl0+6xTAmBCVdne1PrmsSYXA60mU967aHeeWC
	 /nebWw4QKo3ZS+Kg73S1qPsEsdia0Ka2trpFz8n0p4RQGBiAvqH+g0nGdJJjlVKaIE8lG
	 uzsUfLAICfTYc0Hdu3an8WR15ikniaZl3C9X76IPHIUCPq3CztR91E2rdqcl9yN6SWbZ/
	 K6/ZqZipHyfTi/4kmMjO8KisHY9/ei4p/1iZN+3GrGRY+WbqSNSs7xrgbc3IsgfEj0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Xd2n+i3s;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5FE606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 01:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5FE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Xd2n+i3s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795914892; x=1796174092;
	bh=Nndlq7YxBVlw72Pn87TNncM6B9bMni+PXv2U8Oq9p/w=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Xd2n+i3sBs8UhVi4IyrWRz2r8TVTYmYnqQ4YsI/N+U6365/hxAj6ogPFKlUrnqbEU
	 ejrMerYSFnZs5v6kXhN8Rm8kMbhFmdx1aMUgUhaXGsQSmCVlRsgoTjE5MhRIsSiy/z
	 Do5wDOb2t21e4qzN1L5YX8tmXPVJZ7FM6jCB/hHmI+7VijWF44fuhpiiLfCjFlgHDI
	 lul5cN1LfiWWx7XeI7X2N41C8AIcfrN1rSDx47CefLvI943T0tZGtw2k3+iUh5h8ZU
	 AbHyL94AYHNL5fd6gGZB9R+YDOYkQacvZ5qUR+wlxCuygpkUuuzE7X/TVnCdl9L0cz
	 aPrf21WANLjYg==
Date: Sun, 29 Nov 2026 01:14:47 +0000
To: "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>
From: account65536@proton.me
Subject: Why is exportfs separate from mountd?
Message-ID: <mIJvmmMORe60AUjsi2-4qSMxablhdIERvKG9NAhv155q5e_ccwlTMQ0gXjTzZjRes1nFK9HhKSqcgVBGfM7da-v7O_EhgZ2upNCCuVF6stc=@proton.me>
Feedback-ID: 153975737:user:proton
X-Pm-Message-ID: 3b3779f235ef82b326f4ea7032f606beeed42b2f
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Is there a technical reason mountd doesn't own the export table itself, rea=
ding the config and reloading on command, with no exportfs/etab? Or is it m=
ainly historical?
