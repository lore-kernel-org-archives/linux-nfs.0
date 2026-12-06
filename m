Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519514;
	b=QWz3qv+9L3Tt7iScycBaDo9h/yyOcNedsXbFQOGQug7ooPxVcyTWQ5f4152OeS9zHbTq
	 yUiBmcvMUWTc5VIyVHbNc+jaCC1tWjYdS6TvcYbPz8YQuYjQRpFAaeAItLQagldS6kO6M
	 KKJ3sRXlfuDkjb1ZCZ4P+TLM8XynOXodBg8iHvekao8psj/GDgl1FLUVTDpsl2O3rfjN2
	 cRHnRnM2z9mVOJIXmW4/sIhmVFP9itplQCS8pUF7rfTRxIAjFoaxDra14Zt+oHbZV6FZv
	 SXJcDod8ZOOSSJe6mUvP7QuVsgCtLMRfx3mKszQe+y3U2vTqLOI3oq/IaozDJ7Buu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519514;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jHSo4tzDkEZKFX4+ch6UYy7PJD5r6Q/oZPb1mP4eq8Y=;
	b=TepEfKQiOtduao6ujMUPPhnq2D2i7wOL8Uf1ENmX2DmgsMweCAayiLAG6WJ691ffU9dO
	 KS6vEf11WM+DARgkG9JBAIUIcbdVjNQgUaIwPnaIp7U5apVPvG5Hp2tzQx2ZCthBazD8b
	 j6+to+y03PH/tFzdbzCgLQctnKEGBEmx3UF/NHN0BoD/Y0ye0KGbLkAMWyBLyJjciwfff
	 BK+ODAuSTz7UW0mYrl6yx1CySdbgHdWCt4/6LQn4h6va3PRece6+p4OZeDtq7Lik9gMtd
	 /4CEr8WZKuGsC2po1P25173Xk1xji+t2spH31yFFTCzm3a3WY4OzgE+1dx0BbVOogMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTEkFC5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751DC606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 01:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTEkFC5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDAF91F0093B;
	Sun,  6 Dec 2026 01:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519514;
	bh=jHSo4tzDkEZKFX4+ch6UYy7PJD5r6Q/oZPb1mP4eq8Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HTEkFC5eP8cZXulYVRS7nti9Zh27StKfqe1KmT/Wr2lPvnwAkagyw/qIkzT/e6wDe
	 Hbh/ZrCjduJQRLXhQ70sAwNRKf13M8A4QCfiCuPLSb2V//U7SgSGpGQviV96jqAUBT
	 eJdC6BvL5huj82ZsLehGnnWajEYF3tPBYdVvrUcTePzqCjLZV/VaNRYZJwHg++S4eu
	 HMGiVlFNntnN69/W65KmicRCWsjAI1DgAAGId+ruOQO/CXGh5ROOeIPNdFDmhbVGFW
	 dMfkQ8eU+cMxGf3kzUiZWWKsa41/AB6noMEPdnpV4GGBoI158HEvPBgLwLfyQFkz5G
	 fxKlULU5pOu5g==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id EA8EBF40066;
	Sat,  5 Dec 2026 20:11:52 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 05 Dec 2026 20:11:52 -0500
X-ME-Sender: <xms:WLYUa_Y0SJ5wXQykVouoYUdKmZ1qTfQeF7uUj6ecpSPTBXiQbX0Tjg>
    <xme:WLYUa5NkqkYBFKVDr31C0DZt_2YV4Cq3AWhJzf84BMs09BmfE0Up03PmOaO7WEH0W
    S3NUZXH-hQyMkB55ml9bsM0qnxVXC3BTZktYbHZI80eTbIl6cDLZdb7>
X-ME-Proxy-Cause: dmFkZTEz8+GCE/8xQEJBMBe6X1+xa2DyZEUhA0q995F5z7vSo6OATbeENrjOMQIVAapo9r
    G8qxwJOPf0y5BQMcC60Sm7l8yfhAV25VCaElJppTclh0NiHFTOgzamXW2Z7riTy0+rFMvp
    SVmj6oT8Kfy04ThFSvEzOGidxl9zPxQfuOtg8DYHZJlCSVeyrHMyfTv90Jugzyhm1BRYdy
    soAaev1mOUcMHKcqrthOFaBp9MFfnhtpktQGy052yY5FKYr575RGSfmR+2bMv7L2/Yt/gr
    FkIdAfMee/trQECcPC3WfXJKPiUDPldh/SHkS8ke6eWW1qT561I14e5EYRB14K/4U7+8P8
    o5YbpIwZj2yB0adRfsPRN+U4Est6exlgiRGJYnXwiWnaUelXZ6Uffkn256kA5EIqDJ+Lmu
    QKLO19dIIbsR/QD5S6eUdBTOvCVTf8MSHsDAq6Iwnf6Z71n/7MmBS4V7kE+qdoyfBeu9ZG
    sfChwlDTPWPcIzqe/L1N1oTX83qRglmAcwCA7vj2Re7hUTKHd7ADZKZaEJGOA4ZDd5+v+T
    uAWMBTj+SXrcYCgfVuPgzY6MLbDAEVDZwIKvrw31shmJEfUUu5XqC3UJcEnMirI/Vq3DQI
    uMkgAButsV8RVthUyQyM2XAddltYBHvtZyXZr/unwkTHJwtrNK/JpmosJuBw
X-ME-Proxy: <xmx:WLYUa0DKLHbJJW7gOYRyqpBXosSKGvgzbwc7KkpyANh9mqAr9sra2g>
    <xmx:WLYUa0Wr51rrWZECt7_KNvYHK_QHnhahlXlu9UX6-NMkUXVEwsInfg>
    <xmx:WLYUayAgYT_LlM1pvQHeKaY5nOa1_MdOWHf0G6jxZDE7pOap0-VtNw>
    <xmx:WLYUa3-7TevdJh-AitDI-JrC2_MJh2jEg74U410eT7XJhbqjbsHczg>
    <xmx:WLYUa5ECjIkBkdpmk6WX1ur_A3tIpH6Po0sjpLxgglh1HDVUVf0q6BrI>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BD5E5780070; Sat,  5 Dec 2026 20:11:52 -0500 (EST)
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
X-ThreadId: ADXaF7aDSgyF
Date: Sat, 05 Dec 2026 20:11:32 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Scott Mayhew" <smayhew@redhat.com>
Cc: calum.mackay@cdmnet.org, jlayton@kernel.org, linux-nfs@vger.kernel.org
Message-Id: <1b803d4a-2c52-45b7-9a6e-f1a5803f2e53@slotpi15m67>
In-Reply-To: <20261120183610.55288-1-smayhew@redhat.com>
References: <20261120183610.55288-1-smayhew@redhat.com>
Subject: Re: [PATCH] pynfs: report xattrs as unsupported instead of failures if the
 server doesn't support them
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Scott -

On Fri, 20 Nov 2026 13:36:10 -0500, Scott Mayhew wrote:
> @@ -28,10 +28,10 @@ def testGetXattrAttribute(t, env):
>
>      bitmask = res.resarray[-1].obj_attributes[FATTR4_SUPPORTED_ATTRS]
>      if bitmask & (1 << FATTR4_XATTR_SUPPORT) == 0:
> -        fail("xattr_support is not included in the set of supported attributes")
> +        t.fail_support("xattr_support is not included in the set of supported attributes")

This change LGTM.


>      if FATTR4_XATTR_SUPPORT not in res.resarray[-1].obj_attributes:
> -        fail("Server doesn't support extended attributes")
> +        t.fail_support("Server doesn't support extended attributes")

I think this one should remain a fail(). XATT1 reaches this check only
after supported_attrs has included xattr_support. RFC 8881 Section
18.7.3:

  The server MUST return a value for each attribute that the client
  requests if the attribute is supported by the server for the target
  file system.

A server that advertises xattr_support and then omits the value from
the same GETATTR reply is broken, but XATT1 now reports UNSUPPORTED.


> @@ -66,10 +68,14 @@ def testCreateNewAttr(t, env):
>      key = "user.attr1".encode("UTF-8")
>      value = "value1".encode("UTF-8")
>      res = sess.compound([op.putfh(fh), op.setxattr(SETXATTR4_CREATE, key, value)])
> -    check(res)
> +    check(res, [NFS4_OK, NFS4ERR_NOTSUPP])
> +    if (res.status == NFS4ERR_NOTSUPP):
> +        t.fail_support("Server doesn't support extended attributes")
>
>      res = sess.compound([op.putfh(fh), op.getxattr(key)])
> -    check(res)
> +    check(res, [NFS4_OK, NFS4ERR_NOTSUPP])
> +    if (res.status == NFS4ERR_NOTSUPP):
> +        t.fail_support("Server doesn't support extended attributes")

XATT2 through XATT11 now accept NFS4ERR_NOTSUPP without looking at
xattr_support, even on a GETXATTR that follows a successful SETXATTR.
RFC 8276 Section 8.4:

  A server MUST support all four operations when they are directed to
  a file system that supports the xattr_support attribute and returns
  TRUE when it is interrogated.

Thus a server that returns TRUE for xattr_support, or that accepts
SETXATTR and then rejects GETXATTR, is reported as UNSUPPORTED instead
of FAILURE.

Could you send a v2 that addresses these two?


-- 
Chuck Lever
