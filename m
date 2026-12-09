Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F67C606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IuNID08L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lBWHgVv9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA67B61B8E;
	Wed,  9 Dec 2026 18:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VhClIMJJZ4Ew; Wed,  9 Dec 2026 18:55:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37BA761AC5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842495;
	b=sMdwbiYWuu+C7nZyTb962x6GSrSlangKN2ZqP1GRAKY2gie9YSZScOxr4KRra7s3wLpw
	 IureL4yVek2MLh+e4CZ77cHSyyGM99uSmLzIwTZYGzdjD87gZQpDVu/lzF02qBjI6WcQI
	 9e5U610m7FFW/q8G6O2kRHtxA5m2dX30ltrls8i6tVCh2Hzn6q/nws81sNefVebA0MluJ
	 HrDdb+g8bCTdaRFRbjOIe1cwTPFhrrXuUWayCsofcK+FvA3qSGOyNejCia2QkZlQKsEPA
	 E1TevXa/HjivhRRMEnOn0HYqr1DoRn5qEjD9eWqRQ5gHdwG5SfcsQvnheZbYpEiz2tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=bVm/EHb2Z+92Yc9s+9PSNfYfWiHwkF/mlgHGyfBiDTg=;
	b=PmTPG56/4lKriTJqUGiQOK0OqyFEHx1zXA7sSe8k+oB6i2iykEwCbCrqa7bgidkmYCWU
	 NctyHGRpOMah0dPP+B2GTlBkMG8xEbWOYiq+OAJ46sByA5pj91ct/tIDzq+rq1fhSFrfj
	 dzS7mA4lgU02MCxNSP32GZhUTms3OpLkZDFq8SdNucWCqUEJeEruvA7KrcikQ6AmUZ5JD
	 FL0bxD0FyW9Qcg2Ruy3yowbVXHuuvbS1E+qBjmMcEmkq+NIklRik1i/GU6/OhQnirpgYx
	 ihg3/FuDsZzniOgS2YvyGKBRTW2WE2Hm+PXnaKshwnFXiL3aCLgIiMBCeG85sSbcPnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842495;
	bh=bVm/EHb2Z+92Yc9s+9PSNfYfWiHwkF/mlgHGyfBiDTg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IuNID08LHFEdb8Ku7iI4NWu9os6WZkJxj/Qq3pSekr6tFiykxXOi2R38Hv7d4/9Gt
	 Cp2lxn8J1JwLPbz3Q4DRsQdArHmdrs91b8uzkxu7frCdCZurXcrEM0W9Ab/TbWwiWx
	 iCgayf8TKoWMFnysKlt/tJLDX7ei9MhmC3nlbS6xn/vLZ50dcG0hSj2I01ad7DbH0D
	 jihJY7AeMUVFKgXNRnQyeftedlEzNStwMK808J7HZVrgIw6Dfp0j0s17FXLL4T8Gxm
	 KNwCPn1JGZO24MlAdeN88zODpL9yz+hOUb09bmPqNB5sK65WMsC3zcj4nmXHx2hYjM
	 u5fdOaUpBlHyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37BA761AC5;
	Wed,  9 Dec 2026 18:54:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 225CA47A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10AFF40B30
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vLYgyvQPV_aM for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5206140F48
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.86
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.86;
 helo=smtpcmd0986.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lBWHgVv9
Received: from smtpcmd0986.aruba.it (smtpcmd0986.aruba.it [62.149.156.86])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5206140F48
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:30 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMo7xZOn12DgZbMo7x8ZMu; Wed, 09 Dec 2026 19:54:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842467; bh=CAsqBxMLINC/az7BA8BIEOutMFiJpgu1pwnj1z5AjqE=;
 h=From:To:Subject:Date:MIME-Version;
 b=lBWHgVv9OURpjK25N1XipQLL9xU6fVrzSP4CFEN5g0s9jBN47YC7VS9GiWsgjrpmD
 bSI+xIICWOEvwdiWktGpcUZVKq9ZLDg9+58UpWUBBD9zBX9fW5P0KZ1xVZgwzFBAr+
 YNTISxJrtBaMHvYtb4XapwKT7Vsb/FvI0Ema8b3BUw0gSwbbe+gBQfNCz3JQfMswG7
 ATqXjaN+G6c/tjWpZZw9ls5LfYtDbD+H1NXKSV3WoxTZoT0HFz9m9uSD11y6pwAdYQ
 8C7Y7MKNKbPKSU6qJcx1HXW8/+uyJcl3MsY6/GrWhGTlna3dV8/TVokxNRNw32kRcn
 KuH2SsEEbI4+w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Olivain <ju.o@free.fr>
Date: Wed,  9 Dec 2026 19:54:26 +0100
Message-ID: <20261209185427.22172-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD3TIhWQM+UMzSDVUXIjb2MhWuME73ATwqLDVptXWM4WYR1yCSNpJVPz6KXVUGurRKk6KevFPNuW16XV/2RucDebUFzuSDwQmzsczt7sqV8ND7tmrfbX
 lW4rKV0OjEYBRJN7zisxrFCliTQC+mSGdM6NSfrmpnBo2m+u3W4wt2Yk4cqGKtntqByziEnkmM5vfc1w0dZ8A2M74GXHLmZdcOwsxK9FzjQATWeYe7yDQ37n
 AN7wJYRb3Yl8kt/Mzj0LKA4HkNfjJdEqB91bXGPYo3wyN4t/krwYnv0VOEii5ZH2zVB/JchS/a2quABQAn3eHw==
Subject: [Buildroot] [PATCH] package/rdma-core: bump to version 66.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CMake 4.x, rdma-core 62.0 fails to configure on 32-bit targets
(and mips64 n32):

  Could NOT find Python (missing: Python_EXECUTABLE Interpreter)
      Reason given by package:
          Interpreter: Wrong architecture for the interpreter
          ".../host/bin/python"

rdma-core always asked FindPython for the optional Development
component. When Development is requested, FindPython checks that the
pointer size of the interpreter matches the target's, which fails
when the 64-bit host python is used for a 32-bit target. Buildroot
only needs the interpreter, as pyverbs is disabled.

Upstream commit 690d20906cfc ("Build: Skip Python development without
pyverbs"), part of 66.0, only looks for the interpreter when
NO_PYVERBS is set, which fixes the issue.

The COPYING.GPL2 hash changed because the FSF postal address was
replaced by its URL.

Release notes:
https://github.com/linux-rdma/rdma-core/releases/tag/v66.0

Fixes:
https://autobuild.buildroot.org/results/419/419dfa7e2d0965300dedac4a8b06bedf05826fea
https://autobuild.buildroot.org/results/87f/87fac1aaaf67f34054dd58d8a1557e3058767a99

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rdma-core/rdma-core.hash | 4 ++--
 package/rdma-core/rdma-core.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/rdma-core/rdma-core.hash b/package/rdma-core/rdma-core.hash
index e1a7b55587..cf49832a4a 100644
--- a/package/rdma-core/rdma-core.hash
+++ b/package/rdma-core/rdma-core.hash
@@ -1,5 +1,5 @@
 # Locally calculated
-sha256  7e2db2cb97b18047a40a4054159f64e588801bcece9d5dd9be2c4aca8909f6b5  rdma-core-62.0.tar.gz
+sha256  385a3f2e7a919fedcf6c9c4bece4d40717c5627b6dbb1fedc805a50dd819c1a1  rdma-core-66.0.tar.gz
 sha256  99e0df1d009a21d0dfb031600c550fd8f4efc0c6b2a4ef8b34a995aa6f79c9f4  COPYING.BSD_MIT
-sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING.GPL2
+sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYING.GPL2
 sha256  c46a557f25b8ef9bec76526c4e593fc13e6cba27e7ba30d73b6497a689cf06f6  COPYING.md
diff --git a/package/rdma-core/rdma-core.mk b/package/rdma-core/rdma-core.mk
index 93021fd882..08d6525cfa 100644
--- a/package/rdma-core/rdma-core.mk
+++ b/package/rdma-core/rdma-core.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RDMA_CORE_VERSION = 62.0
+RDMA_CORE_VERSION = 66.0
 RDMA_CORE_SITE = $(call github,linux-rdma,rdma-core,v$(RDMA_CORE_VERSION))
 RDMA_CORE_LICENSE = GPL-2.0 or BSD-2-Clause
 RDMA_CORE_LICENSE_FILES = COPYING.GPL2 COPYING.BSD_MIT COPYING.md
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
