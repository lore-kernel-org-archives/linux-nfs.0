Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971517;
	b=oMV+S2Knp7jnC8TRQg7rfy9nMqLDkzoA23GhCTZGBU/c5hz9zHIn3DZft57Y6lQsN8PB
	 ASicY4LWJdEc8gYrBazKu/ekdlPCmQn9A/AAek9cAo6/wlGjrA8NARwkU2NEh7b9nEmyB
	 GObeGEXHWjjltd3GfoTIiuMOS4lEgDRpB1ZAoY/zTlu4HVBvKmLYr4pXE7/sw0b4C/axs
	 6dpqQ0+6zn6Sz1sKUECgAryqmEFfEfl6gn+8h5x95atJXR+7mDKscK+BGyiFJ79iMGGsg
	 6XpRbd4KUUw+UKdTFzYOB0dp6HUvnI9t8a3TwGP/PVgiW/L+/JhEJqyYjr62QEjnxlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971517;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ny0ZvOcdLnIlfvk+9cnFfMmIBDBKNfrT57HnSxMPBMU=;
	b=PGNGRTzk36EinHyp2Y9eJ6J01wuE8H/TN32U5IdJo8o7YpAZ1PR8v1GBBAOC40JWs+KZ
	 kK21HXloa3DWZZT80WaEQGzAyUvF9gLywSpLJbMrQHhmB5jQ7/nQ5sf80I+fwEX5E6QTo
	 H89G9nv5YoP+lwmEiAlw/5GF1/WlGgQ9GWSH4+YN6UhnBPNITavx8S9yBZ4yWkR4V68oV
	 sxmVjDCmVdnC1LJVIPvgW7iiRg+cA08v6UQGaEoeIY7DY/EvtucLgNojhUbnQMW6PJRge
	 2bD9brxZ4P9jhHEvbE1iVg2dmUdkWHbeqikwm07ev3b53d11DGwI98h5vkxk8Lm5zXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obUp6Yk+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4589606A31D;
	Fri, 11 Dec 2026 06:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obUp6Yk+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971516;
	b=MeSLcFonVRXsXGUxN8EkqZv0Yz/VAD0WVBTrIL9lP4tHjzjoK30rPNWISVnicyNuLIIS
	 mSreE1MlCKJcRYysgkzRD59qL/4nCn3c9SPKuq/z82n5oyS3K+pHMLSScwVcONdbP9Iz4
	 yrQqeb2VpGrZj/h/2pyILsniOJ2Y6w4xnuV23jueBH7LxCv2wxCFmnMlWJSRavh4pzP9g
	 SUtso8xcKLXXBftlzmAP2x8YfRyfROMIr1h6Szpyvva5qDIec9vDrM9ccwloOpjM/JEFC
	 RgB7FjfejV2aLwb3yxXj4UvYoxQT2RwHyD5ZWSBMzZmnKXUGhWj+Ena7IlPI6t1yI7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971516;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ny0ZvOcdLnIlfvk+9cnFfMmIBDBKNfrT57HnSxMPBMU=;
	b=dpBsCwt7ZL9srGQupjPcCTmSgSs7o38iBcZ18Azz7w4Sn6+j3GD6GDXcVTGXjo/KsjpE
	 s9Qzmu2aC9+27gUVnwUWR/Hj0JXOcYXf4NFCHCPWiiTl23TlgVuZbskWEq/hITMkmvYXw
	 dgJsq5ffBFO0REuQHY3T8iTnPs7W8TdMw7ssaZ2m9ofcLECUjK1o4TNsas/S30z86zYab
	 FTCffPNKEP7kVqOPnOYvDvHmYCnv1OuMbjsAP1InhZ3GtEwjSEGrt9KWR4pYOIjx9JdYB
	 ZSdd2CXz/iIdRDfDZNgKWj0ad6VzeMQ/LVKDcx6iDRDSIAmXQXAM89Ego7FvIItA3rA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 899B11F00A06;
	Fri, 11 Dec 2026 06:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971516;
	bh=ny0ZvOcdLnIlfvk+9cnFfMmIBDBKNfrT57HnSxMPBMU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=obUp6Yk+qlH/GZGuVjTcW6ZzckYCsoEkfvFAVBf4/8FP1wlbrcEZP8h+O4Nu8zXdi
	 lqODfSOzEiCbDG+aCfAaMYeM8qlU11fpZ0k3q+leCtl/1oVxSHMRffH0wRsM7g8MaI
	 z/fvIvGnj6VLjQ5U1gfG+WJRkek4Fc8Fu+8HkmH1ThmVxV7PZ3O0cMnH1m6oHplOFo
	 GDDyK68WsEqJqiuwYoBxl752Yg7CJ3h4fjh8GU3QEXeFqrktxzwhSg41Pv0gieHLzp
	 M3tpLyoQUX4SdcaYDHl+xCcJTBLIYvIUa8EY19NsbJlEH2FeS8gqWjkPW3BMn0zhlt
	 IE3oOF6/5XxjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D09E5258B;
	Fri, 11 Dec 2026 06:45:15 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Date: Fri, 11 Dec 2026 06:43:08 +0000
Message-Id: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHybG2sC/02NSw7CMAxEr1J5jUsdIFK5CmKRj0uDIKnigkBV7
 04CG5bzNPNmAeEcWODYLJD5GSSkWAJtGnCjiRfG4EsG1SlNigizvxu0KXrUhK7vB72z/tDteyi
 TKfMQXl/dCXRL7RvOPywPe2U3V1UtWiOMNpvoxoqEo59TumHl2/8LWNcPspeTQaQAAAA=
X-Change-ID: 20261211-rdma-bond-61-c99f63bd5049
To: stable@vger.kernel.org
Cc: Chris Mason <clm@meta.com>, Chuck Lever <chuck.lever@oracle.com>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>, linux-nfs@vger.kernel.org, 
 linux-rdma@vger.kernel.org, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Jay Vosburgh <jv@jvosburgh.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, 
 linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
 linux-wpan@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971388; l=1884;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=COPVtTdkJzB49gh5HmP72y03VFCzLR4nyi+IF4bWKNI=;
 b=xVVZJCES59MboLKm+F3wtHUce+oOE/uNSKxEc9z+du9FZjZY2PFsPFKX6BHx3YwU8/llimQKp
 Ohtkbi1qPhQCacS0K+0PQg13FamY3m2TwFlqgDblH8GfVvpG6YFmvoS
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

Two fixes that 6.6.y, 6.12.y and 6.18.y already have, both adapted
to 6.1.y. Each patch notes the difference and the tests that ran on
v6.1.194.

1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
2. bonding: prevent potential infinite loop in bond_header_parse()
   (CVE-2026-23451). This changes the header_ops->parse() signature,
   so 6.1.y's team, airo and hostap callbacks are updated too; with
   those, every header_ops parse implementation in 6.1.y is covered.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Chris Mason (1):
      xprtrdma: Fix ep kref imbalance on ADDR_CHANGE

Eric Dumazet (1):
      bonding: prevent potential infinite loop in bond_header_parse()

 drivers/firewire/net.c                             |  5 +++--
 drivers/net/bonding/bond_main.c                    |  8 +++++---
 drivers/net/team/team.c                            |  6 +++---
 drivers/net/wireless/cisco/airo.c                  |  3 ++-
 drivers/net/wireless/intersil/hostap/hostap_main.c |  1 +
 include/linux/etherdevice.h                        |  3 ++-
 include/linux/if_ether.h                           |  3 ++-
 include/linux/netdevice.h                          |  6 ++++--
 net/ethernet/eth.c                                 |  9 +++------
 net/ipv4/ip_gre.c                                  |  3 ++-
 net/mac802154/iface.c                              |  4 +++-
 net/phonet/af_phonet.c                             |  5 ++++-
 net/sunrpc/xprtrdma/verbs.c                        | 13 +++++++++++--
 13 files changed, 45 insertions(+), 24 deletions(-)
---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-rdma-bond-61-c99f63bd5049

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


