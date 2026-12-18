Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625000;
	b=YkF2zuwRzLaEoL0YiT4WY20US8n3aEokixSRbQYMn+xdt34konXKO9yvJbzuksYNVtrC
	 hEMIpxPL672/Aa4r2yZN9+nahsG7gGB1AIA6ciMLrC/3eWaxvgLYsxWm30Ap0QrHGFW7m
	 PUmZBQUGJbBpG5m14YmUeWFbeDG4WXdl/gPQ+BLkvBSBvgLdYetR3SLDcFU7boRjYlHEt
	 LkNroGNj0Leyyr50T+0txbYCaNUprEMvh3Rok9VlHhO194iXbnflCj8znymdBxoR47lCm
	 mYPphl7npGvq3LP7q8K+JDzebjACsEP72KvLpykeAcKwPEh39l2NAi/w48SRiaM/HZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625000;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nOj5gttqUgF5MiEvpbba6QSm0ZhCuR7XJvEYXNTU6DY=;
	b=YnGgCuaaWSj90Q6ofyRhA42iGidDlfzd4Pmd7/TpfF40og9jSJBboWCteMwLHIefBXTy
	 ZdQyQCE93YwAU+n1zpH0D2aoGs7rJlOfS8X5Y9wexXHyb/4+hBliEAHTWoKSKg4RBl/79
	 xP3JsGE7ZIJLTXfvW0+o90CDcTVRXRc6HOb5YVvAldyIyOaL/G2+hGPohlKhnbc3DoBkx
	 mwm/UMD0z1PofSmquu0h0y/xuf8POY9mOFTj7dWgQl8b4f394vKjas/cet+J7DU5d9gsU
	 7c1v7kr+iLKcRRDYQIxCoYUZWIER69G0OFSdQW509iYMjYH4ty4bi1WcWyTwjAOlI/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1YZ7H9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940D7606A32E;
	Fri, 18 Dec 2026 20:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1YZ7H9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD181F000DA;
	Fri, 18 Dec 2026 20:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625000;
	bh=nOj5gttqUgF5MiEvpbba6QSm0ZhCuR7XJvEYXNTU6DY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=D1YZ7H9r5OnBAzkmKhEc8pQ9bg6Ncge6kZjbVSJn6roOgiECLaQjRrvIDAE1jT7v+
	 mt4mnx1nOJxsKL0DvP+p7KQolEYpNksJgQPiz6UPccOWd/y29KSGBQs26UlzRcNbXl
	 0Gjg9UwtnkbUf4i301VRICR5nQvFK5Rv9FDzNZY2Q1jRcuI1dsjkQ8lwjw96/nplA1
	 qA6qI1RKAG1hg+N0TnZLeRkJYgClYTV0Do8q7uHuhV4l7cDchYiXd2f5FsoZ+HPHih
	 Wka5BVDuQSCDfeuuJ1dcRtypGIothI4Nw2TMoBcBhtra3hYOGRnQa16gQV9YMXPPDf
	 PH3yvurc2x7gQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 3DBE0F40068;
	Fri, 18 Dec 2026 15:16:39 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:16:39 -0500
X-ME-Sender: <xms:p5Qla6YFUXMLyHwCm_WP9Zo1CB8yE6O371rXDWgnzzvLQXfYiHICPw>
    <xme:p5Qla4NfKenOQOm1c69XHoKlJTzsFAw4bGKjyPfzLnChLIW2JxpM-q0XMwAZEC6_a
    kbvGRnn2QCBZ8aJeSqTz8SNLz8jLrSzmC4pcv4PHS7Ea0RtiPGo3L-->
X-ME-Proxy-Cause: dmFkZTE1Oufj2MMGW2mD47ghEqJgUTuSnqx103InxA5wIPmyjqAp6G+dG1egnqNX/s6Mjc
    J4WQ9AUXmEKUxd+1k/aJiRzDPRlSPKKG0rnkFp1t2BqrDweG5tgwrl9FSdNKRgaustbrdf
    cU1eh2gGQTjOFR9K2Tj0wuOJF1M4AEhHx8C6o5yqt6/5z41oCKNZvq9iB5x51eSGInAg8+
    RzPAr4jjcQnhcoO/vvKrdn0C/WJKedSLFL0srx6CxCC0Bi8lZp4K+Hqt+/XsWpgYd0DQCH
    5e47jS9Bf2VT1M5jsIAFB6sTxsbXSbE4Zt6pMRLGD81hWzgGeQDlTiRHBizpv7kh2Iv0IZ
    DbiktuLkF7DU/lZqBbVBKhRdTd7S/Ua3xc4c8AEjj7msW1lUG5S/bgA8ohbXp4SP3Drcqu
    u/QB/8u8YLAQQKNGQxMHFFEEAOvf6xpwnhaFnsq+UJ3FUEOXi1t8zcvtCV+wt/gIHnSOhQ
    HAdMShiSmae7e+Rdv7XodfRNhS0iebL68ZZM28ZhzIlNIP7ajpWo5c6oAEaZtZQdxwZ3Av
    kfp4+u+X/EZQ5tBQWdMkeF3hxJQ+1/3VEyjDGxWFpPhE35KwZ+N9izau+Rqi6yrYBdDS7v
    WBf4kqhYOqtUQOhYtWU5GRU5gOcNEvZMmvH7UosHDRU/sWZb2FczAkgIr8dg
X-ME-Proxy: <xmx:p5Qla4evtDejI0Fk_ZSuOHcSlQgY9uQhl4sdUPHvv7S4JeWuNDv6yg>
    <xmx:p5Qla14_vGMr0X2UhNnfgRwSn9pD_15ZStjaoSqJiJ8gU78FzsveIw>
    <xmx:p5Qla19wMrcJm5fD5gzX8u_JZt8_AXWIZmDVyJQeFBUGxbnLwOmI1A>
    <xmx:p5Qla3EKIaceSPgxg4jQz0lMRIAB39osm4cRPAY_SDcIG-TaZdsKjg>
    <xmx:p5Qla6VvoU9a0v5gAUQJuByD2mnQZSRU6GYtVDrgKWJvVu_KeFL5kXpK>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 19FD6780070; Fri, 18 Dec 2026 15:16:39 -0500 (EST)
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
X-ThreadId: A39giDi_jrwo
Date: Fri, 18 Dec 2026 15:16:18 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <bed8fffb-a06e-4d70-b550-940f2f050362@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-5-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-5-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 05/13] nfsd: hold freeze protection while revoking each state
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> Holding freeze protection while revoking also lets a delegation's
> timestamps be finalized normally, instead of being skipped with a notice
> because the filesystem is frozen. Finalizing uses the revoker's freeze
> protection rather than taking it again.

On an overlayfs export, the walk protects only the overlay superblock, so
can't ovl_setattr() still wait in ovl_want_write() for a frozen upper
filesystem while nfsd_mutex is held? That wait isn't a regression, but
either finalizing should be skipped on stacked filesystems or the commit
message should exclude them.

There seem to be a lot of janky corner cases for overlayfs exports.


> Fixes: 39657c740644 ("nfsd: allow open state ids to be revoked and then freed")

Should this tag be d0424066fcd2 ("nfsd: check that server is running in
unlock_filesystem") instead? As of 39657c740644, write_unlock_fs() called
nfsd4_revoke_states() without holding nfsd_mutex.


> +	if (++*busy > REVOKE_BUSY_TRIES)
> +		return false;

When one stateid's st_mutex stays busy for about a second, the walk returns
-EBUSY without trying any of the stateids or clients after it. Can the
walk skip a busy stateid, revoke the rest, and then retry the ones it
skipped?


-- 
Chuck Lever
