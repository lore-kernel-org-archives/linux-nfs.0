Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076070;
	b=q4npKJQ3DGgV6/XBQoF6t/QnvQk+LuMf0kC7CBPuBqe7D1K+4t+Me0qC/gHqKrd/ZLot
	 rv/LSFOJ3BVhogtBkaQLncKFx+66zfMfD3C2jitVnAo18W8Ayr8BIyWiByTv+WbHQf6J/
	 bDmIN6uVjvp8PUl+HZrRCUL83V3xdJAj4lF2FfcSYxNE/JzgqT6xdWTY8/qUUofUY3IyN
	 6SNYLkFbDS7KT9vOKYJAPRQ13dxeWKeDw1pmsD6Kg/+7gNrUfy1rF4yDmFjACGopXzk/p
	 8NbZzxsx3tVgQRGUhBtMQhOEAJ0ruzxjFNhfeFgO0+KP3Sf+Dzh0+iNkrP+6SxhMLgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076070;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/vLqahRSSdWh7dC7UwFxSz7HaKd9C8K/fQM9+ZLIatY=;
	b=oxkX8XUjIRLgdU0FgowQkdGXRFc3wmCSsLg9AFmhS98SejOkz32foWkneTvAaUPZBCEj
	 CRAghBlIYcEqwmr5UO+LGpkETFY3ytm1E07rberI/72lDqP3C0nw+qOfCgpcCXpMDufLv
	 451o59AbEfsRK38vl5VB3tTIVliZarDvlZFOYZiL7rwrSi+GD8zLfpJKuuc+fkoyB+FZ6
	 IWu9kbjDOsAw79cL0EytA+aJGOpYK9GY8NmZcTx2daKqDCTqKPIRfX6Z5Mr/d7KUBJ6NC
	 KB2mAJHgzY1kOIKHUPg2X8LOjmIV4up/ACYyLjR4mt98k+has7urqYwDKZ/Q2g7HUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAnpySM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B564606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAnpySM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FE31F00926;
	Mon, 30 Nov 2026 22:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076070;
	bh=/vLqahRSSdWh7dC7UwFxSz7HaKd9C8K/fQM9+ZLIatY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HAnpySM4o/cIzyzNy7ELk7HgfCbK+fKtGfvbrzNdPy2GJo+VpJ+GIGKVC4ypEghz+
	 HKptoNeAjiM1LsosC8TwnazKcFUjuYFwd1QQ2cWC6XN+QECOTwyYOCIFMStpG3fWjs
	 FSXUJB1pDKVSCIHYFBIK57g/izRZHbl6MLpSOMSI6gaxTG1d5/n/AB3HISzDK6mhfj
	 5rDwuxijpEZ/ahBq3/yHVeJfVsPVE4O3DieSbvY1+/A5UbIjSI5UOVP7+aiO4W/BpH
	 lo0cQMfQ1QaBjC88D0XUDKHqmiklXRlQfH8OFBMS60QwP6MmViy83a0/10GB4SbJMo
	 qo8bsBftFdJFA==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 17:00:55 -0500
Subject: [PATCH 2/7] xdrgen: Do not emit an empty enum of procedure numbers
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
Message-Id: <20261130-xdrgen-passthru-v1-2-eb16e76fd3ee@kernel.org>
References: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
In-Reply-To: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127; i=cel@kernel.org;
 h=from:subject:message-id; bh=+ep36KOzu52U0SwUvfaDXtqOgwrFwxncvVND4VqtRJw=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDfIi5CW61PvnEMXSY6tn6kWsVeNaJJZnfRJ8M
 dY9djWHN1+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw3yIgAKCRAzarMzb2Z/
 l6haEACSeEzBIuvhUnv5VYU8iTv0kDHEA9Ql2Ts/Cn65Uen2Da4pktu6KYTUO/RJVyTmqyRuE98
 iuirl1s5rjeEFbMiDjPIxWoeKEdp8xkXNJvSJBbqhUojRG8uMBGOV87oPDeBl84HLjzJOefxPXr
 aso5vH2lbUrUt2s0MqGDNkl9expX8HTZeAmgQihE7D+h9LoQb3PMwgFk0jinoOi/uwUPRp8eyDx
 Zl6bn5NDcW8drJbUC6MMfm8dVNj+VgMd8Sek8spVbJNP80LK9phNPYzW8rHnDUyq/TwOjronGxX
 EkBlP1SzaTi6AqdxdAOAgfU4GM9tDZb+pti87tz27weyN9cCXOuPon5dgbf0SSfjA/fuhQp6Aqw
 HJYIXD9QhJpkPFW+dSbDc6g3YFvT0NaeTFX+lpKYD7non/IlF5xZz0fjiCsI3h5pQ1tTybUH2j2
 w70yzAAoI72ct6w+8GTEMadm9/6pYaF+axL2gjlelwn3z9pRz5RM29Dv+zDZ7aoHsd5ofxAZ37o
 t8eNoNqCM2E6v7J2e7UZ7QefiJPZPhHLWiaKPbidVCUQR7XY06JctuIk300eSeUXtjZtC0yg2D8
 HQdSSxA/AYf3iXV4dhT6CtS9cy/i9ejztyhJEEprbctbZv6FV/sJP2WY0ibboxsauepxHCHLJiY
 fQxeyEwyR/xzreg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

emit_version_definitions() opens and closes the enum of procedure
numbers for an RPC version even when pragma exclude directives name
every procedure in that version. The result is "enum { };", which is
not valid C.

Emit nothing for a version when all of its procedures are excluded.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 tools/net/sunrpc/xdrgen/generators/program.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/net/sunrpc/xdrgen/generators/program.py b/tools/net/sunrpc/xdrgen/generators/program.py
index 37f9655c83fe..511ff6a545f4 100644
--- a/tools/net/sunrpc/xdrgen/generators/program.py
+++ b/tools/net/sunrpc/xdrgen/generators/program.py
@@ -14,6 +14,9 @@ def emit_version_definitions(
     environment: Environment, program: str, version: _RpcVersion
 ) -> None:
     """Emit procedure numbers for each RPC version's procedures"""
+    if all(procedure.name in excluded_apis for procedure in version.procedures):
+        return
+
     template = environment.get_template("definition/open.j2")
     print(template.render(program=program.upper()))
 

-- 
2.56.0

