Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693277;
	b=fXV7Na5JgN5KzpyIXUgKEQu9OD+e2Xe5zTdiplAjCuYYA6JxMj5fbZja+iD3sJmJm/XH
	 ZE5VB14F5zdN2wN9eqJVYbxknVOptCJ3O7+Jq6/615VsLfLHJd/yxInaAJpruGJAdRD3a
	 Pdp/SAZSi8qxG3CRp1+PY40N3I+erg7HCwj3OUGgtYYbyK9LKC1EP1sS0EIFHAdbYGPgh
	 sMgJ+ioaWJjYMAYCr8FdB75eEn2QQhHzEkYChWXU4o1QhxDiEHaZ59iIAzVWpeYmt/d1l
	 U3GDi25wokNDSLuuPAffHNW7Fx0viHa6rTDwLlMJZvqc+KixdisG/trsnilDuq3Qbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=na+oFW2Pb/vjl0YOXkWFSP1+YoNsruDI41ZHUU1qksE=;
	b=yDu5nkUq+NEqOTfmyhAtXniEeenxAzpv8LIGXaIztmib/fIFYV3AlnqgleB4LnxH/CPQ
	 2uP5vHZ3LH7YErymwYE4cnlPUBd2/hDpYjRMhOM+FmjG98QZlvOCbGHINe/5N36BJ02az
	 LVRyKQkAX+PR8BDipJMVfW6s7W/1OcjOpupEupBdD+0jhQw5inYQldmlBF7LhzLFTVuKM
	 IAthna+QxBlzdp/XryKV/AkF+9YoNMZbdSH2aiJtxLQXHOGK+J7l97/KETMfodCypv7tg
	 A6fpkEmVBpgMao0cRQYkRQj9NaQWxC1Dwyf5yPNvixPYGtkfBwJnB10tIETaiAXMk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrAhu1Fd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5941606A335;
	Tue,  8 Dec 2026 01:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrAhu1Fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C3E1F0092B;
	Tue,  8 Dec 2026 01:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693277;
	bh=na+oFW2Pb/vjl0YOXkWFSP1+YoNsruDI41ZHUU1qksE=;
	h=From:To:Cc:Subject:Date;
	b=UrAhu1Fdw8A9pVeJvF4NB3YOKruUWsnqFTeO0B/oUSMxn586JBbfd/ZEPXCCgYnAh
	 giTDnC/cHMvqf9Z2vlLsuT8wPEEX4cP/8LLRAotEi5QS7ex8ZqA5iMfJMR4vAeg39i
	 oIiYc18XCB6YV3/gYthCcdZI9yDTskVXyUhdN9saHXNlcdT3aQ0yVPnzuw1LEw5CTl
	 zwrBefBFufowkWf72vd9XL0w87E9RUziaThwnmH6d4DM+wVTtKqvEHcoWM5IezSHac
	 vf+P4yGS+zHqjiskP8hEeuxZStk7+Fsw0xODVPOODpo82dUQXd67XrQMuef3I86nsF
	 Nu+axtHBUuu2Q==
From: Sasha Levin <sashal@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>,
	Christoph Hellwig <hch@lst.de>,
	Daejun Park <daejun7.park@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pnfs/blocklayout: include linux/pagemap.h in extent_tree.c
Date: Mon,  7 Dec 2026 20:27:55 -0500
Message-ID: <20261208012755.2570332-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit f770d34f7112 ("pnfs/blocklayout: report data lost to a failed
LAYOUTCOMMIT") made ext_tree_mark_committed() call filemap_set_wb_err(),
which is defined in <linux/pagemap.h>. extent_tree.c does not include
that header and only gets it through <linux/nfs_fs.h> and
<linux/nfs_page.h>.

The pagemap-headers tree in linux-next removes the pagemap.h include
from both of those headers ("nfs: Remove pagemap.h from includes"). With
the two trees merged, the block layout driver fails to build when
CONFIG_NFS_FSCACHE is disabled:

  fs/nfs/blocklayout/extent_tree.c:756:17: error: implicit declaration of function 'filemap_set_wb_err' [-Wimplicit-function-declaration]

With CONFIG_NFS_FSCACHE enabled, <linux/nfs_fs.h> still pulls the header
in through <linux/netfs.h>, so allmodconfig builds do not show it.

Include <linux/pagemap.h> directly.

Fixes: f770d34f7112 ("pnfs/blocklayout: report data lost to a failed LAYOUTCOMMIT")
Reported-by: kernelci.org bot <bot@kernelci.org>
Closes: https://d.kernelci.org/i/maestro:e6c2e817bbb13b4860911e73ce6c66ae2729dd90
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
The header change is 5d5e31b22113 ("nfs: Remove pagemap.h from
includes") in the pagemap-headers tree. next-20261207 has it but not the
new caller yet, so it still builds; the current NFS linux-next branch
(3e1999173432) merged with it does not.

Built fs/nfs with both trees merged (x86_64 defconfig, and allmodconfig
with NFS_FSCACHE off) and on the NFS branch alone.

 fs/nfs/blocklayout/extent_tree.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/blocklayout/extent_tree.c b/fs/nfs/blocklayout/extent_tree.c
index aa657be6cf989..c80324283483e 100644
--- a/fs/nfs/blocklayout/extent_tree.c
+++ b/fs/nfs/blocklayout/extent_tree.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2014-2016 Christoph Hellwig.
  */
 
+#include <linux/pagemap.h>
 #include <linux/vmalloc.h>
 
 #include "blocklayout.h"

base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
-- 
2.53.0

