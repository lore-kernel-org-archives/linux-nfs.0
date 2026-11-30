Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064532;
	b=aiLJ/4VbgjlV6/xQYvViXoj95CJDJ6vZQ8xSGMLcsfe909ZdOgaM1rCiu8yePjWrmQfn
	 a6xm0Yke53tGSKR+iaqtQrb92zQGiZw/Q5k68DMbyb83uvcs1G98CUykI/ijyC0TdwxQD
	 1mPi+VRNwbhYayc76J+4A+zfNElApYJUXZ4KLMkVy9gJM2Dx43P0RjMLmjgmhZJMbBMc/
	 A8Ul5dgXIf0MsZ/eIaxjRokgbiEqlKAZMwfxCpMQVGhw6CH8RG/+CJo6Nuxm4E5PQLLzT
	 DvRe2dQYgMj+mvQcfRaEt4PcmVdFmNbQ7yVSevvTBnArtvSc0tlskP+k8bLgb3r1/9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064532;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/BDgcP96/ohItKzAtcmFuszVujoMHOa18c/uBmwATAk=;
	b=p+xHpXg6D/03n9PFOhffS+YDvg/Eua6sLvm/yAVb5bRIGn+ePqDNvhgLr0QLSOLsM4qa
	 L/g2TKZ39GvQ5ZBF1Sc2ycsf6M11MDYYDvz7dKvIaapkBy2VDoDowPDiDutybsq/mdpQF
	 0koMa3kqSY+RFxMTOTsQQa1OxSXDYcfCfdGgFrHb7BJ7CCwTtJwEaQr2osQPOKqx6GnRE
	 Fjnp2A1Ssknsjlqb7HseGqyAgXhzCcZgEnZa4UWWS35ETFOx9Kg0pZQ/327gnNOgNjyZj
	 +jDUI4QVZK1ubiFHRRAXic1nkSw8q31Z4xMJEKi4PVVce5TtxGUiHBJdfB+bASPh9QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWccW1+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775FD606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWccW1+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97BA11F000C1;
	Mon, 30 Nov 2026 18:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064532;
	bh=/BDgcP96/ohItKzAtcmFuszVujoMHOa18c/uBmwATAk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=JWccW1+RGtuunvEZix2yrQZMtneAQJRwNO7Rtk67reLm001xu0lACH+mJHanFM2WK
	 nnTzTXS1hD29GsSpsnZs+FrwQ88oIz71EFINp3lp/MbAl5ahI0obtH8nWjkKxM9Gc3
	 PJnzmHL2SOAMQoNbKX3tUvSw0HU6ycotT6DeQSZNIgNjE0joCGITrBGLfbsUSIVFMP
	 oHa+0YmdIpP+qE9Yr9ADC84naqAGOpKQhh57gvUix8Bel8VRQmVaS/+dtBNzB22zjo
	 O3f5kADO4WrXeEGuh8aMsH9ZIXNX2ImULvJjTYuhmVsLsl+rBiWe7QNpMUdTrKH2Hf
	 YPygFKCl5eN+A==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id C539AF40067;
	Mon, 30 Nov 2026 13:48:49 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 13:48:49 -0500
X-ME-Sender: <xms:EcUNa8eQu4az59pmRAMnIUp7wJA4-WRujxHGc88HXrirphUmuCUuuw>
    <xme:EcUNa5BC8sbi15xiWZqFy_L9iBmayVc6lYyKaY60iYHZFQILHnP6GJb0PlaAozyhb
    -Steh-7Jcsav9g4omMTCQGAU7_X5ceVg1xWr5PoPWzGsPDOHKn2gCs>
X-ME-Proxy-Cause: dmFkZTFwwgmyjnYcr2Z0G8t44FX3EkFiRaX56WnEt+01rz4hUuOvDYh9naPPlw76SVtzL7
    5hayYe8+EaG4wiiQd7Aw6B+doKps2AfzH/TzKJKY3VWKlmPxJ8bibjndMZha1ApT3lBdzz
    epVtTGsiXDyi7bE65up+8kg2Z411sVFg37oP63gczma7PRG/vItrMO7NwEfBXzgg+wm8jb
    ZEpOMvQOmI3enqXfW4xLaarM43jjELxqFVTCbD4NKPSuQ6CuGL3VrJmg8P+TBWZua5RQrw
    7H2A9dRbWQ3an8TZuMWssFPk3+9bUrUlbOIG4gyrKM1WDeF/ylcqq8PM0skSK7W5FoDHNS
    qahZvj+nf24oFW83E5xErDWMeVQfNT+T+iofW2hMy/1BNEOAY287LWA/ihv9Lwxkko73/B
    RdZmnaqUjmt2TdBrRwRaApxh+aeWyh3PCoO8dzGESz0qp7MMgiI4ffdWs27eGBSw2DCYMj
    Hbgt32XhtRrLHDofqiU4omAdCL5jEr8aDp/5UBLXbNt6jiGLTUT7vNQazgVto6SAGrp+GY
    jeIJwXw94A6E5wRjKo/U0JKVc/QyZo/5bX8VFSxp4WtHINZHG2vDW8mpqDDUSz+8LV9IHa
    Xf9BZjJatUzZDh8Zl0ScTIxoRVzIyj124wvQuQZKsJIifjU7N30goLEV1P2w
X-ME-Proxy: <xmx:EcUNa5yrp_abfr2YyIPKsECNzOBKqv3bcDP4pnzJ-MWXT6QG8SOobg>
    <xmx:EcUNazRXS5qV4p6ZDpy9Rl-PQ858UAMId7hcSRh0P1OPCgzT_LgiIw>
    <xmx:EcUNa59nmwYzt37n8_qBT3GSr3QHX94sgiNM5i1uGrNQr7PW5DiuzQ>
    <xmx:EcUNa5v2j7gf8ytKP7YdBsjS-KxXQ_w8s4wQ2OCYP3u3rc5cRgn9LA>
    <xmx:EcUNa5OSgjCTXP9TH6zDbwv2X7xbeIMLE61jxmBbQrFcy-N7oduLKnWE>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A80D1780075; Mon, 30 Nov 2026 13:48:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASRCCrbWnyT-
Date: Mon, 30 Nov 2026 13:48:29 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Dominik Maier" <dmnk@google.com>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, linux-nfs@vger.kernel.org,
 dmnk+artist@google.com
Message-Id: <716ed146-ca0a-4eee-9230-6c2dfe2b3de9@slotpi15m67>
In-Reply-To: <20261130160419.2644777-2-dmnk@google.com>
References: <20261130160419.2644777-1-dmnk@google.com>
 <20261130160419.2644777-2-dmnk@google.com>
Subject: Re: [PATCH v3 1/2] nfsd: return GDD4_UNAVAIL on nfserr_acces in
 nfsd4_get_dir_delegation()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, Dominik Maier wrote:
> diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
> index 92a92b3e6da8..58d8faa67e31 100644
> --- a/fs/nfsd/nfs4proc.c
> +++ b/fs/nfsd/nfs4proc.c
> @@ -2934,6 +2934,10 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
>  	__be32 status;
>
>  	status = nfsd_file_acquire_dir(rqstp, &cstate->current_fh, &nf);
> +	if (status == nfserr_acces) {

nfsd_file_acquire_dir() can fail here with nfserr_perm as well. When
the open itself is refused, nfsd_file_do_acquire() passes the error
from nfsd_open_verified() through nfserrno(). A fanotify FAN_OPEN_PERM
listener that denies the open returns -EPERM by default, and an LSM
file_open hook can return -EPERM as well. In both cases status is
nfserr_perm. That status misses this check, so the COMPOUND still
aborts before the GETATTR runs, and stat() fails as the commit
message describes.

Would it make sense to treat nfserr_perm the same way?


> +		gdd->gddrnf_status = GDD4_UNAVAIL;
> +		return nfs_ok;
> +	}

Nit: this block duplicates the exit further down in
nfsd4_get_dir_delegation():

	dd = nfsd_get_dir_deleg(cstate, gdd, nf);
	nfsd_file_put(nf);
	if (IS_ERR(dd)) {
		gdd->gddrnf_status = GDD4_UNAVAIL;
		return nfs_ok;
	}

The comment that explains why NFSD replies NFS4_OK with GDD4_UNAVAIL
instead of NFS4ERR_DIRDELEG_UNAVAIL (RFC 8881 Section 18.39.3) sits
only above the second copy. Let's have both sites jump to a shared
out_unavail label, with the RFC comment moved there.


-- 
Chuck Lever
