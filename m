Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445641;
	b=Sok8gNBGSKwp29oI4WaKxgVvRhCfdxAC4+nLCjkE9ZXUt4/xys1t6g1ajxojoDY7CTFj
	 m8uOFwE+FdcfqBSCrXrEQDS39DuW7Z700EVkLBC1/Crj9uv5ye9Dddz2LenWvw2tMDu3W
	 5nxnH+Tnlp9/mvhPnYG+cAS0ipixoQ3UXlk55nhjqq20LPm513c809d33bWip7DVTOyKD
	 qyJAZ25pfVhffK9eJDzJjSU4F20xUCqd2BCP9ZR8ozHctojNL2Yr3zdj5IuJvx1ZnwTiO
	 ZwQ3TbhJEszPMudL8RJakKoAFqHY97dKlQvKEK+CxFM4CzPMjtiq7yKdxHmA4yLsOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445641;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=7Is1sV8pOeNeVbc45YSbZGJxZtJeYbbR2Cr5nUaQFF0=;
	b=aHRZuICqS83hBWj+eEB9tJSDRQUfkI/fZOakIvL5Sb39P1fGbPz6cAaracnkpe40Zh9W
	 mUSIer6GGVTWVgOQBRz/rQT4mnzuzWxqvB5owI9o2npKTEM9DQNY8Kjc2dOYo7col5scO
	 2RPLQLvYKMc6ilI2JZWjrOQ6UM++6nLD+qZFCymJ/BkOL7448ur8l/gbOSLIxTyy/Bc4z
	 Smf7qPN3+fDOvJaDkKLCY8/31g/5ocEtq/h+LaoSCqGS/fcZMosIKNoNphm+AZj9HhvCl
	 dinWzcW3c0fkFVJ1o6O/DFQ+gmuUB0HID84TKSLeTRsuehyH5CcKaHSJx3DzqyV6aEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJn3RsvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DBD606A31D;
	Wed, 16 Dec 2026 18:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJn3RsvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 139801F01562;
	Wed, 16 Dec 2026 18:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445641;
	bh=7Is1sV8pOeNeVbc45YSbZGJxZtJeYbbR2Cr5nUaQFF0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RJn3RsvQhYSHl25CUX5G11HxsPd5Y9u2JL55TyUbFAHXEb9dUTWR+Sr9eYTXKNyMU
	 Kx1byVfIdXDWvy4oag7Cmf67MbAaVf5qNnUNCECSEIN/J9ZFGW25w34otdk/PCW9eB
	 Qfc2VAK7JXS/VCdHdBb6/keTG0M8sLZdE37v4Er8+mvF3H8xcoxeoqoLc2iO9vYmOl
	 XH/8n58WK2DGwnE7keekcwbHZ+ZUxm2x1+jkL9BZcwxF+p/7NMAZHWfM5qjvHaztSr
	 PrdYWKtKV8l6b1/YyCoy/GJol1S4ajarBzCjTwMjmtBplzrEaMPEVYZ8HgpBSwJPa4
	 Ybq1b8HCGCs2A==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 5447DF4006D;
	Wed, 16 Dec 2026 13:27:20 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 13:27:20 -0500
X-ME-Sender: <xms:CNgia4O8m5bnfnPOqr_yxnXE0A-lsMW2-8SvDbTWbUaC7ukj5f6t9Q>
    <xme:CNgia5zJ_0mkcYObGJG27jnrwawRsQ9QI3BN8K1y_bieakBKY_UdgnlmAV4jascHn
    PL2xu2FS9v8I4J1z4jMOkAHkqDdgyWGp55z7hFNc8N9Wye-bFJOZTA>
X-ME-Proxy-Cause: dmFkZTFNpOTZ7OYJelpMjd8Iq2/KXT2r6N2f/ZSNX5CV/uTZbyJrUHP0B6flvnPtswkLb8
    fVH03FmHb232ijDtPidslpSKzCZMatVjzlSufOqs6FzB2Jhq+al9WQvulpdDKdYaqMwtYh
    R0Qs7o9byYN059FRq4UUfylV/j/uyEJotiz05hQly6lhPZcr5rFC50HBJ8aBVUb2h+FulB
    BE3Ynd1idSC+boqv8bTKw0zZaaJZFUTfUfe1dqrWXMlY1uos2w6UT/3UlNq3g5nG3SyFpn
    b/2UGUnAAhxm587wMAhkT70xlgc6e+/aaZTAUXQWjA7R7RVz3DXkI5TB/vwNVElTg4h3UO
    haGUevRvohXY/mB1IenS9jS1HANDHkPfy4ln/j4/4bXYytKpIRcIFODJuX25LjjyNsx5eZ
    NhUsCX94jyHt5he+BreS8K/RSvnihfH1fYrT/yDJPV28aOl2iq3fwiXLggjOGvdjgnAU/W
    Czl/59h+fLkBZAIV6cusYBn05VXZGRkolhVs+4KYAzkmG+3+lCg4+efkCPxP5EP5hpe5O3
    jCb+J1jTqC8ktaPD3JL8f8G6bG36GSnO9uaTCbg2msTaw2SCDeMkYT9Z6jlLL5aTMqNQvg
    rOuLEuGymrwBOMiCBie62EsC0+YidKkihkmGR70T1s9KoMAc7yGslWcCpteg
X-ME-Proxy: <xmx:CNgia3ti_J3cNwEPwc0T4k3puQyNE8mhYrE0bf0HVVEa9Qlsx42S3w>
    <xmx:CNgia0duDFkNTvi9qv4uk2GaHcMPnsu4FTW90sJ6ufCPF82wM9YQlw>
    <xmx:CNgia88OltOj2llkH6CuaXmuBOvfIRYSlshfFaP9NL-PGxUZA7VNUg>
    <xmx:CNgia3QoukOnAApNByULclw4naGXmhA92hOHuGlGLPHGMVvbuzAY7g>
    <xmx:CNgia1pGqYA1zIFeygim26KEPBL6tasdXwXQzsz7v70wZENQ-L9Kp0f_>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3895478007C; Wed, 16 Dec 2026 13:27:20 -0500 (EST)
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
X-ThreadId: AVaxL3zA0ZcF
Date: Wed, 16 Dec 2026 13:27:00 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <99110e98-3016-4ae8-808e-265a3df48f64@slotpi15m67>
In-Reply-To: <20261216151901.83988-1-bugs@stellman-greene.com>
References: <20261216151901.83988-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] NFSD: Advance flush_time and purge the file cache on netlink flush
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Andrew Stellman wrote:
> nfsd_nl_cache_flush_doit() purges the export caches with cache_purge()
> but doesn't advance their flush_time, which nfsd4_encode_fattr4_change()
> reads for a V4ROOT export. An expkey flush also leaves the nfsd file
> cache populated.

> +static void nfsd_flush_cache(struct cache_detail *cd)
> +{
> +	time64_t now = seconds_since_boot();
> +
> +	if (cd->flush_time >= now)
> +		cd->flush_time++;
> +	else
> +		cd->flush_time = now;
> +	cd->nextcheck = now;
> +	cache_purge(cd);
> +}

The comment in struct cache_detail reserves flush_time and nextcheck for
internal use and asks cache owners not to touch them. This helper makes
NFSD a second writer of both fields, with a copy of the logic in
write_flush(). Notice that write_flush() does not take nn->nfsd_mutex.
So a procfs flush can run concurrently with a netlink flush of the same
cache. The two updates can then lose an increment or move flush_time
backwards.

Let's add an exported helper to net/sunrpc/cache.c that advances
flush_time and then purges the cache. write_flush() can share the step
that advances flush_time, and a lock around that step would serialize the
two paths. The netlink path does not need to set nextcheck, because
cache_purge() does not look at it.


>  	if ((mask & NFSD_CACHE_TYPE_EXPKEY) &&
> -	    nn->svc_expkey_cache)
> -		cache_purge(nn->svc_expkey_cache);
> +	    nn->svc_expkey_cache) {
> +		nfsd_flush_cache(nn->svc_expkey_cache);
> +		nfsd_file_cache_purge(net);
> +	}
>
>  	mutex_unlock(&nn->nfsd_mutex);

nfsd_file_cache_purge() closes each cached file synchronously via
nfsd_filp_close(). When the export is a re-exported NFS mount, the close
can wait for dirty data to persist on the upstream NFS server.

The netlink handlers that fill the export caches, such as
nfsd_nl_expkey_set_reqs_doit(), also take nn->nfsd_mutex. This function
has just emptied those caches, so a slow close here blocks export lookups
for the whole namespace. The procfs path does not have this problem:
expkey_flush() calls nfsd_file_cache_purge() without holding
nn->nfsd_mutex.

Maybe move the nfsd_file_cache_purge() call after the mutex_unlock()?
nfsd_file_cache_purge() takes nfsd_file_cache_mutex itself, so it does not
depend on nn->nfsd_mutex.


-- 
Chuck Lever
