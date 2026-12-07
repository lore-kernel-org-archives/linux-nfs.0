Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796606644;
	b=q6GPm+JLGKsR/ArCKtwuqCPNDFaQjDdKA55EnXQ6b28o5Mxv1WK8RsicQ3zQK19M64Dj
	 p8USvlphMhO4fXe5CG5HHUwhHcNB/IYlpEGdhmJwu9gEnGERBIorh3aIsmzeNqQCgyOMg
	 qMuPWGFeWsqR03P+qVFT2Uwyml7mPNDmRuRyVpr+JAJiFUMX18KSeJidhuFyVsf+No6sZ
	 Nu0G11rvIR//EAT9dWlqH2wC5p3jP6PvHCuAGBgZcJ1Ilm2ECmh6hgowfq99QxvJTLQU+
	 TLVV2GqsJ1YHUuQ85pdEjm0auSRNWlVIfzQONLVHJ62pDElkIqBelTlKVMKhoqpy6Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606644;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=TZLWiA9tZ4pIdtfH5CB7mNiEzc0m9IyIaD6263DWI6k=;
	b=iQcjclWFn0kL6oSrr6i9DshdlDrDtH0h1yIrJT1usVULv4ykY1z/nmXgckleTl0jzfUa
	 LczWt04fpN3pF0efy5P5YBiINCMdPIw0cXcosdHK1j+t4GfH8Izm+iz0gzudmwtr5TBBL
	 ANasQyjjLrcsiQwwLh2h/QjJE38Wcw4vGDYRZeZOxkcsOrXG3hkXpekumyp4N56AmXV31
	 sDL6BpuGZ+l3aeaoi02mR1ek58v2Sq2DjzajHgEeq618LTPFSVGqdjOs5hrfVFMVZ2woy
	 525Qz6b0Yyzwp/+sqqVkS7arKlspqHw+QuJQzaK5GDnLj3D3xn3KL6VCtPllmNmmnYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yiyuzhou.io;
	spf=pass smtp.mailfrom=yiyuzhou.io;
	dkim=pass header.d=yiyuzhou.io header.i=@yiyuzhou.io header.a=rsa-sha256 header.s=zmail header.b=YDsnXz4U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA450606A31F;
	Mon,  7 Dec 2026 01:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA450606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yiyuzhou.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yiyuzhou.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yiyuzhou.io header.i=@yiyuzhou.io header.a=rsa-sha256 header.s=zmail header.b=YDsnXz4U
ARC-Seal: i=1; a=rsa-sha256; t=1796606557; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WubWxiw5gVTziyn7Hv3wfg6XDRD5GogsiutYROhz/zUudfTscH7a1wkYpH6srkXNouBSSqpCzFvzZiiJGuWeU2dVGjGZj3l91cQTd9Z3rZP7WypiMkaNS5NrOycgZi4zCU69TStH9r2T0g0I+qbMRdrnI+toYkSnMiTFVG1uaFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796606557; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TZLWiA9tZ4pIdtfH5CB7mNiEzc0m9IyIaD6263DWI6k=; 
	b=d4slp0rYKt0ITDWJ+6yViIHpV+dM4855UbmR3owB4oFaP1tLjhlZN6NPVQzDyzS6ZriTRU3EKBQh4sN4G02oR8xTHDDOzJMSa0mUZww4PKmtlUJ2mlwFwy2VKwAORPAaqjzq/Uj7HrXqEwrjuVnZ9YjJYmUGibtV+TF8eOLcVgE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=yiyuzhou.io;
	spf=pass  smtp.mailfrom=yiyu@yiyuzhou.io;
	dmarc=pass header.from=<yiyu@yiyuzhou.io>
DKIM-Signature: a=rsa-sha256; b=YDsnXz4UVevOo3euAzyyF45s057ft8fex7l0MPlzLqedNe9VWrHuEIrQVG4IQqmj5yE40MPXMq66wXXuo+ljhh63XHV78zarHzjY16UDpCTfx0mqcnRWQxNFKbncpUNUAcT7w+Lz8gNxzunny83/I92NhnqNyCPFvAiiSeQC8JQ=; c=relaxed/relaxed; s=zmail; d=yiyuzhou.io; v=1; bh=TZLWiA9tZ4pIdtfH5CB7mNiEzc0m9IyIaD6263DWI6k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796606555654368.3514030312725;
	Sun, 6 Dec 2026 17:22:35 -0800 (PST)
From: Yiyu Zhou <yiyu@yiyuzhou.io>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yiyu Zhou <yiyu@yiyuzhou.io>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sunil Goutham <sgoutham@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Alex Austin <alex.austin@amd.com>,
	Andy Moreton <andy.moreton@amd.com>,
	Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilesh Javali <njavali@marvell.com>,
	GR-QLogic-Storage-Upstream@marvell.com,
	"Theodore Ts'o" <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kees Cook <kees@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-net-drivers@amd.com,
	linux-wireless@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH] treewide: fix typo "accomodate"
Date: Sun,  6 Dec 2026 17:22:24 -0800
Message-ID: <20261207012226.3663099-1-yiyu@yiyuzhou.io>
X-Mailer: git-send-email 2.56.1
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
X-ZohoMailClient: External

Correct "accomodate", "accomodated" and "accomodation" to their proper
spellings. scripts/spelling.txt already lists this typo for checkpatch.

All changes are in comments. The copy of include/uapi/linux/elf.h under
tools/ is left alone, as tools/include/uapi/README asks; the perf tools
maintainers sync it separately.
Signed-off-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 arch/powerpc/mm/book3s64/hash_native.c                | 2 +-
 drivers/gpu/drm/amd/amdgpu/vce_v1_0.c                 | 2 +-
 drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c       | 2 +-
 drivers/gpu/drm/tegra/hdmi.c                          | 2 +-
 drivers/net/ethernet/cavium/thunder/nicvf_queues.c    | 2 +-
 drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c | 2 +-
 drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c   | 4 ++--
 drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c   | 6 +++---
 drivers/net/ethernet/sfc/siena/mcdi_pcol.h            | 2 +-
 drivers/net/wireless/marvell/mwifiex/pcie.c           | 2 +-
 drivers/scsi/atp870u.c                                | 2 +-
 drivers/scsi/qla2xxx/qla_iocb.c                       | 4 ++--
 fs/jbd2/transaction.c                                 | 2 +-
 fs/nfs/flexfilelayout/flexfilelayout.c                | 2 +-
 include/linux/i2c-atr.h                               | 2 +-
 include/linux/time64.h                                | 2 +-
 include/uapi/linux/elf.h                              | 2 +-
 lib/rcuref.c                                          | 2 +-
 18 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/hash_native.c b/arch/powerpc/mm/book3s64/hash_native.c
index ab2a80e59011..dac0ce89b4af 100644
--- a/arch/powerpc/mm/book3s64/hash_native.c
+++ b/arch/powerpc/mm/book3s64/hash_native.c
@@ -75,7 +75,7 @@ static inline unsigned long  ___tlbie(unsigned long vpn, int psize,
 	 * We need 14 to 65 bits of va for a tlibe of 4K page
 	 * With vpn we ignore the lower VPN_SHIFT bits already.
 	 * And top two bits are already ignored because we can
-	 * only accomodate 76 bits in a 64 bit vpn with a VPN_SHIFT
+	 * only accommodate 76 bits in a 64 bit vpn with a VPN_SHIFT
 	 * of 12.
 	 */
 	va = vpn << VPN_SHIFT;
diff --git a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
index f8ad4688c58f..a196f37b549a 100644
--- a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
@@ -550,7 +550,7 @@ static int vce_v1_0_early_init(struct amdgpu_ip_block *ip_block)
  * Ensure that the VCPU BO has a 32-bit GPU address,
  * or return an error code when that isn't possible.
  *
- * To accomodate that, we put GART to the LOW address range
+ * To accommodate that, we put GART to the LOW address range
  * and reserve some GART pages where we map the VCPU BO,
  * so that it gets a 32-bit address.
  *
diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
index 72fc28feefb2..ff2da754ff40 100644
--- a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
@@ -895,7 +895,7 @@ enum dmub_status dmub_srv_hw_init(struct dmub_srv *dmub,
 	cw4.region.top = cw4.region.base + mail_fb->size;
 
 	/**
-	 * Doubled the mailbox region to accomodate inbox and outbox.
+	 * Doubled the mailbox region to accommodate inbox and outbox.
 	 * Note: Currently, currently total mailbox size is 16KB. It is split
 	 * equally into 8KB between inbox and outbox. If this config is
 	 * changed, then uncached base address configuration of outbox1
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index 54880e5d5256..6cd95f87ca3f 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -520,7 +520,7 @@ static int tegra_hdmi_setup_audio(struct tegra_hdmi *hdmi)
 
 	/*
 	 * Tegra30 and later use a slightly modified version of the register
-	 * layout to accomodate for changes related to supporting HDA as the
+	 * layout to accommodate for changes related to supporting HDA as the
 	 * audio input source for HDMI. The source select field has moved to
 	 * the SOR_AUDIO_CNTRL0 register, but the error tolerance and frames
 	 * per block fields remain in the AUDIO_CNTRL0 register.
diff --git a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
index 3ffa672ca29f..8e5a7756f8ab 100644
--- a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
+++ b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
@@ -178,7 +178,7 @@ static inline int nicvf_alloc_rcv_buffer(struct nicvf *nic, struct rbdr *rbdr,
 {
 	struct pgcache *pgcache = NULL;
 
-	/* Check if request can be accomodated in previous allocated page.
+	/* Check if request can be accommodated in previous allocated page.
 	 * But in XDP mode only one buffer per page is permitted.
 	 */
 	if (!rbdr->is_xdp && nic->rb_page &&
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c
index fa4ea1258d29..3ff613f6d3c9 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c
@@ -337,7 +337,7 @@ int rvu_set_channels_base(struct rvu *rvu)
 	/* If programmable channels are present then configure
 	 * channels such that all channel numbers are contiguous
 	 * leaving no holes. This way the new CPT channels can be
-	 * accomodated. The order of channel numbers assigned is
+	 * accommodated. The order of channel numbers assigned is
 	 * LBK, SDP, CGX and CPT. Also the base channel number
 	 * of a block must be multiple of number of channels
 	 * of the block.
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 199723d5ec94..5505bb0a8c72 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -2168,7 +2168,7 @@ static int nix_check_txschq_alloc_req(struct rvu *rvu, int lvl, u16 pcifunc,
 		return 0;
 	}
 
-	/* Get free SCHQ count and check if request can be accomodated */
+	/* Get free SCHQ count and check if request can be accommodated */
 	if (hw->cap.nix_fixed_txschq_mapping) {
 		nix_get_txschq_range(rvu, pcifunc, link, &start, &end);
 		schq = start + (pcifunc & RVU_PFVF_FUNC_MASK);
@@ -2302,7 +2302,7 @@ int rvu_mbox_handler_nix_txsch_alloc(struct rvu *rvu,
 	mutex_lock(&rvu->rsrc_lock);
 
 	/* Check if request is valid as per HW capabilities
-	 * and can be accomodated.
+	 * and can be accommodated.
 	 */
 	for (lvl = 0; lvl < NIX_TXSCH_LVL_CNT; lvl++) {
 		rc = nix_check_txschq_alloc_req(rvu, lvl, pcifunc, nix_hw, req);
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
index 7fadd0e1329c..0124d1ea09f0 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
@@ -3067,7 +3067,7 @@ npc_get_mcam_search_range_priority(struct npc_mcam *mcam,
 	 * - If reference entry is not in hprio zone then
 	 *      search range: ref_entry to end.
 	 * - If reference entry is in hprio zone and if
-	 *   request can be accomodated in non-hprio zone then
+	 *   request can be accommodated in non-hprio zone then
 	 *      search range: 'start of middle zone' to 'end'
 	 * - else search in reverse, so that less number of hprio
 	 *   zone entries are allocated.
@@ -3094,7 +3094,7 @@ npc_get_mcam_search_range_priority(struct npc_mcam *mcam,
 	 * - If reference entry is not in lprio zone then
 	 *      search range: 0 to ref_entry.
 	 * - If reference entry is in lprio zone and if
-	 *   request can be accomodated in middle zone then
+	 *   request can be accommodated in middle zone then
 	 *      search range: 'hprio_end' to 'lprio_start'
 	 */
 
@@ -3242,7 +3242,7 @@ static int npc_mcam_alloc_entries(struct npc_mcam *mcam, u16 pcifunc,
 	hp_fcnt = npc_mcam_get_free_count(mcam->bmap, 0, mcam->hprio_end);
 	fcnt = mcam->bmap_fcnt - lp_fcnt - hp_fcnt;
 
-	/* Check if request can be accomodated in the middle zone */
+	/* Check if request can be accommodated in the middle zone */
 	if (fcnt > req->count) {
 		start = mcam->hprio_end;
 		end = mcam->lprio_start;
diff --git a/drivers/net/ethernet/sfc/siena/mcdi_pcol.h b/drivers/net/ethernet/sfc/siena/mcdi_pcol.h
index b81b0aa460d2..0d91f4f36298 100644
--- a/drivers/net/ethernet/sfc/siena/mcdi_pcol.h
+++ b/drivers/net/ethernet/sfc/siena/mcdi_pcol.h
@@ -6861,7 +6861,7 @@
 /***********************************/
 /* MC_CMD_CLP
  * Perform a CLP related operation, see SF-110495-PS for details of CLP
- * processing. This command has been extended to accomodate the requirements of
+ * processing. This command has been extended to accommodate the requirements of
  * different manufacturers which are to be found in SF-119187-TC, SF-119186-TC,
  * SF-120509-TC and SF-117282-PS.
  */
diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c b/drivers/net/wireless/marvell/mwifiex/pcie.c
index ecbe864b0797..061ee3e2a8ca 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.c
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
@@ -1403,7 +1403,7 @@ static int mwifiex_pcie_send_data_complete(struct mwifiex_adapter *adapter)
  * are filled with payload length and payload type. Then this payload
  * is mapped to PCI device memory. Tx ring pointers are advanced accordingly.
  * Download ready interrupt to FW is deffered if Tx ring is not full and
- * additional payload can be accomodated.
+ * additional payload can be accommodated.
  * Caller must ensure tx_param parameter to this function is not NULL.
  */
 static int
diff --git a/drivers/scsi/atp870u.c b/drivers/scsi/atp870u.c
index c608d22ad2c6..ed00d3625467 100644
--- a/drivers/scsi/atp870u.c
+++ b/drivers/scsi/atp870u.c
@@ -1127,7 +1127,7 @@ static void tscam(struct Scsi_Host *host, bool wide_chip, u8 scam_on)
 			}
 	while (1) {
 	/*
-	 * The funny division into multiple delays is to accomodate
+	 * The funny division into multiple delays is to accommodate
 	 * arches like ARM where udelay() multiplies its argument by
 	 * a large number to initialize a loop counter.  To avoid
 	 * overflow, the maximum supported udelay is 2000 microseconds.
diff --git a/drivers/scsi/qla2xxx/qla_iocb.c b/drivers/scsi/qla2xxx/qla_iocb.c
index 88bae1166a24..62e85531a3ce 100644
--- a/drivers/scsi/qla2xxx/qla_iocb.c
+++ b/drivers/scsi/qla2xxx/qla_iocb.c
@@ -4425,7 +4425,7 @@ qla25xx_build_bidir_iocb(srb_t *sp, struct scsi_qla_host *vha,
 
 		/* Allocate additional continuation packets */
 		if (avail_dsds == 0) {
-			/* Continuation type 1 IOCB can accomodate
+			/* Continuation type 1 IOCB can accommodate
 			 * 5 DSDS
 			 */
 			cont_pkt = qla2x00_prep_cont_type1_iocb(vha,
@@ -4448,7 +4448,7 @@ qla25xx_build_bidir_iocb(srb_t *sp, struct scsi_qla_host *vha,
 
 		/* Allocate additional continuation packets */
 		if (avail_dsds == 0) {
-			/* Continuation type 1 IOCB can accomodate
+			/* Continuation type 1 IOCB can accommodate
 			 * 5 DSDS
 			 */
 			cont_pkt = qla2x00_prep_cont_type1_iocb(vha,
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 85d84d909f78..505a65ac3970 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -203,7 +203,7 @@ static int jbd2_max_user_trans_buffers(journal_t *journal)
  * Note: because j_state_lock may be dropped depending on the return
  * value, we need to fake out sparse so ti doesn't complain about a
  * locking imbalance.  Callers of add_transaction_credits will need to
- * make a similar accomodation.
+ * make a similar accommodation.
  */
 static int add_transaction_credits(journal_t *journal, int blocks,
 				   int rsv_blocks)
diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 5c289737366f..f3b76c1f87ef 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -135,7 +135,7 @@ static int decode_nfs_fh(struct xdr_stream *xdr, struct nfs_fh *fh)
  * I.e., kerberos is not supported to the DSes, so no pricipals.
  *
  * That means that one common function will suffice, but when
- * principals are added, this should be split to accomodate
+ * principals are added, this should be split to accommodate
  * calls to both nfs_map_name_to_uid() and nfs_map_group_to_gid().
  */
 static int
diff --git a/include/linux/i2c-atr.h b/include/linux/i2c-atr.h
index b52a7b9ec536..3f4d5dca5394 100644
--- a/include/linux/i2c-atr.h
+++ b/include/linux/i2c-atr.h
@@ -24,7 +24,7 @@ struct i2c_atr;
  * @I2C_ATR_F_STATIC: ATR does not support dynamic mapping, use static mapping.
  *                    Mappings will only be added or removed as a result of
  *                    devices being added or removed from a child bus.
- *                    The ATR pool will have to be big enough to accomodate all
+ *                    The ATR pool will have to be big enough to accommodate all
  *                    devices expected to be added to the child buses.
  * @I2C_ATR_F_PASSTHROUGH: Allow unmapped incoming addresses to pass through
  */
diff --git a/include/linux/time64.h b/include/linux/time64.h
index 9934331c7b86..49f8f25e4644 100644
--- a/include/linux/time64.h
+++ b/include/linux/time64.h
@@ -36,7 +36,7 @@ struct itimerspec64 {
  * Limits for settimeofday():
  *
  * To prevent setting the time close to the wraparound point time setting
- * is limited so a reasonable uptime can be accomodated. Uptime of 30 years
+ * is limited so a reasonable uptime can be accommodated. Uptime of 30 years
  * should be really sufficient, which means the cutoff is 2232. At that
  * point the cutoff is just a small part of the larger problem.
  */
diff --git a/include/uapi/linux/elf.h b/include/uapi/linux/elf.h
index ee30dcd80901..91995dbd3ad3 100644
--- a/include/uapi/linux/elf.h
+++ b/include/uapi/linux/elf.h
@@ -408,7 +408,7 @@ typedef struct elf64_shdr {
 #define NT_AUXV		6
 /*
  * Note to userspace developers: size of NT_SIGINFO note may increase
- * in the future to accomodate more fields, don't assume it is fixed!
+ * in the future to accommodate more fields, don't assume it is fixed!
  */
 #define NN_SIGINFO      "CORE"
 #define NT_SIGINFO      0x53494749
diff --git a/lib/rcuref.c b/lib/rcuref.c
index 5bd726b71e39..6e7aa8dea2c3 100644
--- a/lib/rcuref.c
+++ b/lib/rcuref.c
@@ -147,7 +147,7 @@
  * All reference count increment/decrement operations are unconditional and
  * only verified after the fact. This optimizes for the good case and takes
  * the occasional race vs. a dead or already saturated refcount into
- * account. The saturation and dead zones are large enough to accomodate
+ * account. The saturation and dead zones are large enough to accommodate
  * for that.
  *
  * Memory ordering
-- 
2.56.1

