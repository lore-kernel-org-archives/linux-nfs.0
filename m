Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697920;
	b=fHtyEBOka0VviBQNGtoKp+iEE2DFJgmYtTkue1jnJ2S4xbtv6YyiYG4E3fZx9zO5BwIg
	 N+EuIuFjWRK6gbgyKdihbJuIkrPWPha0w2o1ea4tjrWpeZS1WCivb9UWnLOcYIGIrxgYf
	 sin/wpkj283mXW9p5k//KsAjEMOEf17rnVu1iW2iCsstrLcV8Ypga3JoA4COE1Im50Cu8
	 hJXs4KJWVT3m8nlI6/qmbpYk9oLB/yh4+NQxdokSYs8YpwAZ9lIBbLfsj6dMAFDA6pQZq
	 Ks3H+fuxDOUm24VFQhwhUoiGMFtYmdvoeIM0lhjSijNJFK2ZmVt2k3zftudEk6sR/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697920;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=cn3oJbeY+X8jOVUwJk6qVK23+LhJsUXaOyisst6tX94=;
	b=Dp5TCzsBAUKgQk1RQumB9JgMDvg07n3ouii6DuZMAhV2Zt41qDPk4hDG6vLYctPfs0xm
	 +DjcDa7LWzN+BHD9wJ45ULAVPDRKKb5enBboSSIqMSrxIfimWlWjCVZVQOHpwK7zF/3Xb
	 sc7VkvNrJIjS/GDB0lczIHY9T+3CFbTImU5EzFDiwmhwGxPH162xR18DTCRAktd11pgUF
	 oTNlL7isc+KwpV+7+e5HlyrdZ2oVw27z+PrNO2Qx5qhhgdk26eTGdeScH+QPyCnT/4sn7
	 CgUqCZ5KJFTM5U4EQGoMYaKipZ/lfyHQBkGi4MtmXqYru7jw9Wu1Gyxpsq6qhlSIRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgjiuCkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BA5606A32F
	for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 16:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgjiuCkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0673E1F000D9
	for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 16:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697920;
	bh=cn3oJbeY+X8jOVUwJk6qVK23+LhJsUXaOyisst6tX94=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=IgjiuCkpTkZZfzExlhhUHTeRuETDNd0fo+cuYAZa9gOw04QfkbZlM5USPdzsqCi3t
	 RitPoTYcdS9Ck+m+dFnrxsz5+mAetQtafRn57Ra0DShZp5+/FEWHiydPfGN05lCsUG
	 IuXU7lWjMN/+oKWmJ0EnR1Ytbc7GyNJSKSWgWsQ3+v3sqifeHd5yz+jwwgUZ8Mofrg
	 /mON5ssfVAWIgFn7XC91tisEEnbHy1kl/7twHOfb0DY+yNL7BUE2eLBuAKxy9pPrD3
	 Y2LJJJw4gNwc0cixNj2e/b376gkhPzVC4OVB1uFVRCbetueT5JM6ifuLzYxNMxSlsd
	 cbkb3BBTIVT8g==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 5D232F40066;
	Sat, 19 Dec 2026 11:31:59 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 19 Dec 2026 11:31:59 -0500
X-ME-Sender: <xms:f7EmaxORfeVZD21syF5fH9dvIcyocO8p1sndYM-jj7zYLcVW4jsLAw>
    <xme:f7Ema-yq4Jm-EsUseepF4RIfqDELneIO_3iDcNjoO50SGsyiEoMEZ1YgXe7paedLm
    eNiLMpByzKoUsl_sKcZwE-zN1FM1-C0nPrIN9segHl4PVOggBNpDKHg>
X-ME-Proxy-Cause: dmFkZTGRHttMDQHdz3jiQBKp1Xt3IBnX5eZrf4YrqGH9begnnimNJnsVJjqbWjmDThAVxP
    rG9SWThNDTC48MjWrVxmY1ZkRmZH3SkDZxdZx/ZVzsIUPpdcN88xdnHVU/mTkqCONvcZ45
    Fd1RcJai4k+ZDG8Z3x1ZXj/NBFngabB5wvq6pUGsZ9qmA/h/+16P2cyr0qycb+cainaLz3
    bfHYRIzF4He+uWQK/YrbkKLev/6Te649aon8+FLcUgr+GurQSCGbHn5mkq3iaVdh/TITBI
    iLBlq1RsH5vJZ7VH2QW7lj98BQtnGrM9R065q1QQ4AepHZxKb0HGD3BJgFW5iBkTMT3nrq
    XS1hSytBqQh29iWtlXrPCxmZRc3IvrnwzGVB/ioYW7vEBrMqtyGNJ9dU4Xnblp/V+nFXlr
    t4IwB+vxTCmpaLWOjC6bp8gI1IYQ0x7oepLUNiulWV44IbkmY30TVVPHMrn1gyyBI7TI91
    hgdjvBR2PHBph2DwGdLJO4AWNHrCfopyytCg8IyNw5rbuxpCkuSsnoe8aGq0O0tiWXBLlz
    2cXZXij4qA8jVik/BlkLhk4GjJRQu1FfQw/Hg0tZgryA0uNgVh4ntu9mC4Z+5AQfDqYR7L
    xJsTLQs26fHKGDdo/NisQb5n4ZeUId91c8gr3ua+icgqp103qulAsaY7JDgw
X-ME-Proxy: <xmx:f7Ema_5i6hcn3iDrcexoDe3b9LJtS8hNAUJ018LZ6DfjdIemWWZtow>
    <xmx:f7Emay2jvnHKUCmW_ibuuFDre9n0Y5ioZMEbwCVwDvT7G3ZrZF6cSQ>
    <xmx:f7Ema-BlCBJudYl85ZR4DPUjLwSILRkxpOEI0c6Nk4dE6x29QGJPIw>
    <xmx:f7Ema82LMgGD1WRmRqs3Rt-9C4AWdvlvbyWxCxUHYiIuf9WY_rEQLQ>
    <xmx:f7EmawtnsG6dIG4RjrOdKi92-3bL9m-cL7ZMu2-Hdz6hCVuZTntbp8vY>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 41CA3780070; Sat, 19 Dec 2026 11:31:59 -0500 (EST)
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
X-ThreadId: A5CVKzIX8g2g
Date: Sat, 19 Dec 2026 11:31:39 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Zorro Lang" <zlang@kernel.org>
Cc: linux-nfs@vger.kernel.org
Message-Id: <1611afd6-7c26-4a02-bb74-8f23be117cff@app.fastmail.com>
In-Reply-To: <ayaYVlwRROTT4Hac@zlang-mailbox>
References: <ax5zKS6O7HHO6mLH@zlang-mailbox>
 <a3232380-e06d-4573-a61c-1f9fb8ab89a8@slotpi15m67>
 <ayaYVlwRROTT4Hac@zlang-mailbox>
Subject: Re: [Possible Bug] NFSv4 20+ min client recovery stall after server-side
 exportfs -u
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Sat, Dec 19, 2026, at 9:58 AM, Zorro Lang wrote:
> On Fri, Dec 18, 2026 at 11:27:30AM -0500, Chuck Lever wrote:
>> Hi Zorro, thanks for the detailed report.
>> 
>> On Sun, Dec 13, 2026, at 9:46 PM +0800, Zorro Lang wrote:
>> > When an NFS export is removed (exportfs -u) and re-created while the
>> > client keeps another mount of the same server alive, the server sets
>> > SEQ4_STATUS_ADMIN_STATE_REVOKED (0x20) for the affected state.  The
>> > client's state manager then enters a recovery retry storm
>> 
>> NFSD sets that flag in every SEQUENCE reply until the client has sent
>> FREE_STATEID for each revoked stateid. Each time the NFS client sees
>> the flag, it schedules another state recovery pass, and opens wait for
>> the state manager to finish.
>> 
>> My guess is that the NFS client has forgotten one of the revoked
>> stateids.

> Looking at what we've found so far, I think I might be able to try
> fixing this, if you don't mind.

I don't mind at all. I'm pleased I was able to be helpful!


-- 
Chuck Lever
