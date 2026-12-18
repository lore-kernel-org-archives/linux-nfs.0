Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625090;
	b=vLoyZ5Plm1zumyac1ZuGKnINpjG5OdocJ+Wps+naJIBsfyIp+EkOTzOqu+0kBtAuDuZR
	 9PapXy6y+kln5Q+jdup4sIXq9jQQh78LpXSkL8LvCdT7vNH0paWvkQc1ySTYln2IxHi0B
	 /3rOTCIu3UYyT7n5BxouB5pDsabCHN2/IzYo7Rabhpe3OJypXD7hoO7OojO2cTqo059B0
	 eeJ/0ZW8XYa+qjbb4/DAijKXQ2JWyLjSMoOh5uWijkkengzbk48+E6EF9CywiF3a/D+4X
	 wUSGc29Tzh1hvSA1xrtT2uKC/IRzJPrrDJiRoiY5tIJFYh8NEVoZUJHYc6pQ+O/BJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625090;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+yJ3d1es+ZHlk4OiBGWtz6AJixKCy56RSZJWzyBYF9s=;
	b=K36tFamiaGvZiJHyDmWwNfOxExsLYe2ZufFBzGq4IXKDpz2Pl6HUUuq4T0FylIIVo22Q
	 H3C7ukf+HqaUiQf1o6gzoJAsX+/zgmMHhJmXHt1lF29LKWihd+XJEVuyvq733jbS34urS
	 OO6+c/+1bIV7tFvAyMP0d++DfVrfGONfZEiPoX7QSrr4H3MXvi/wW/QqgAcfN0dzHB8lB
	 mze/lWaDp73DrjMdv8kmJAI36y6W0oYSdFiwbWj2JMtY+3wSxziR0DXLFE/1eQNX24JPc
	 5OwXX2X6sUJAxJlDrV3kGLTVbpG0Y0ir6MOX1XFRWgQC4w9K9eSuFDAsZgfr2Oq+BCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doq6RUle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2813B606A32D;
	Fri, 18 Dec 2026 20:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doq6RUle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEFC81F000D9;
	Fri, 18 Dec 2026 20:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625090;
	bh=+yJ3d1es+ZHlk4OiBGWtz6AJixKCy56RSZJWzyBYF9s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=doq6RUleBnjW/IO8/Bh8G35OCOgaUtNY0CN92iQSL9FYBH0FI0yusShIuryIVH6uL
	 4L/uCk3ZI7ajLYVkCuTxl8OUR/vgNNIIfAMrnYngeZdD61Wj+rMVW/yQ9thC0YibHA
	 EUGMYx7YuzT3YVtVZoqRk6ST4YFuLm/nkF5NLSb6P/mlsz8drQ5vnU3EE9AZhcIqAK
	 M7FyDagLhd/DrwRLJ2Anpye8BEXAOVfQBcy7AUdADz/wI0B7j/UCoeAJtRpwJKXYfI
	 Nze+fNXjmFFe5tnBsDFW1HpIo6ISbGBz2FFjZC0iT2UqtYAwJP47okkQXPcua1z2fT
	 U7/TZkJikmu0w==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 133F0F40068;
	Fri, 18 Dec 2026 15:18:09 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:18:09 -0500
X-ME-Sender: <xms:AZUla8L6Y6wcKaDzMSxbKxn1JTumDFUrisbPznxnsPUBQxiiO45hkQ>
    <xme:AZUla2_kQnwNRghe9Rp10h_8hs8u45lGjHgTYeFxyY4XkyZYm35NDzTjZN4Bbjh34
    ZmoH0ML9vZLTISgL3Yi0Ph-sL57IaioMrnDKpM_IH8ZpxseucdORd89Bg>
X-ME-Proxy-Cause: dmFkZTEi5ZuZHXafZe5lfW9+WIRAiXw60XHWg+mnPx7MMRaCakMRIfQ0Ph3REIcTk/whDg
    nLBMkS2JbUGEhPGJMmraWR2WVgldEj8hd07jyfUW9XbCfRR/s+2QhOpvuz2BH9fauV+B6K
    vjY5OqGX0611BVsk0THSySgQHbnjcPw4Ee5S5InWriTyeXdfD76YbV3XDtmmWYrdqPUoum
    iKa/CwSigxAh2Rr6TN52KI258dE5ApigNQVAFnbVHG7dxNFw2GDIA/I979enDPFetpyDjH
    1ybbOxmhKTizksM0CGmtzHZdEKSyNG7Wtbyl+QuD0DizER3V/+ngqNwr4WxSqnAaPPinIk
    xuRirPsxb/cSi8Js/aA15Flw6diQpVzQdOkeuNld4waWr7FlEVEv6cz9X2Nq2JIUrfuUZp
    qJHEHDgYDXLhn6kKSQUeboTiE7Wv2QDJ5VJ50y8u5UaALFQQYWHQF3z9t/tiEdUWxVxEe2
    Q9qg2qC4lZqQxtUP4bLkS8imeOBJX2o6D+9zffWqKBtON0sfzeeEZJXcZkFd65n1IlcuH0
    hTbepQVKbzGsGRnxxxGCHXECF0/jszTnd+1ngNBt2AgbOT25Z5YFzqOpevAVHESxQAd936
    Vwgr5e1i1SX7wyyFwYpHbA9YvaBO4gJMESecloBeUle6nv1KeZYJDCkJrbBA
X-ME-Proxy: <xmx:AZUla-oxeEE6SuZ5aFZxNBsPomHmCEeVv5J7BJ_gyUAehUXZLVSS2g>
    <xmx:AZUla5NjiUSb1tLhwHsOyT62B-AjFFqZeLXoHY8E_BEOAhwwb2hT0g>
    <xmx:AZUla3qwH1eEBr72pKpyTi_h2rfWWPrnBkOG9B6dDmzEzgvnQKdy8g>
    <xmx:AZUla0vB-D3hUcTUkwTKtbTQjuczusNM3PCuPy_GTc8QaOpyAVFqAg>
    <xmx:AZUla-2G1XcK6sf9k144oXd4zeOx5bt1Z-zx3y9jujJFjUFExOE47X64>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id EC28B780070; Fri, 18 Dec 2026 15:18:08 -0500 (EST)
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
X-ThreadId: AV6qjDbwlYzB
Date: Fri, 18 Dec 2026 15:17:48 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <c1fe4e01-a635-4d0e-9400-bb0229666121@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-13-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-13-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 13/13] selftests/nfsd: test timestamp delegations as a local
 process sees them
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, Jeff Layton wrote:
> +open_with_deleg() {
> +	for _ in $(seq 1 60); do
> +		exec 3<>"$WORK/mnt/$1"

The NFS client waits for this OPEN in TASK_KILLABLE and bash catches
SIGTERM to run the EXIT trap, so the runner's timeout cannot end the
test if NFSD stops replying. Maybe a child process could hold the file
open instead, so that SIGTERM kills the child and cleanup() still
restores LOCALIO?


> +	# Private copies of the state nfs-utils keeps in files
> +	mount -t tmpfs tmpfs /run || return 1

NFSD calls svc_bind() even when only NFSv4 is enabled, so on a host
where /var/run is a real directory the kernel can reach the host's
rpcbind through /var/run/rpcbind.sock and remove the host's NFS
registrations. nfsd_netlink_listener.c mounts a tmpfs on /var/run in
that case, and this script needs the same mount.


> +	for conf in /etc/nfs.conf /etc/nfsmount.conf; do
> +		if [ -e "$conf" ]; then
> +			mount --bind /run/empty.conf "$conf" || return 1

nfs-utils loads /usr/etc/nfs.conf and /usr/etc/nfs.conf.d before the
/etc files, and an empty /etc/nfs.conf does not unset a
state-directory-path, port, or lease-time found there. Should this
loop mask the /usr/etc paths as well?


-- 
Chuck Lever
