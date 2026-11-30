Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E8B606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jNg9jMmf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L+oVv7bn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48235606C6;
	Mon, 30 Nov 2026 09:59:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 40YS6QcIJjmJ; Mon, 30 Nov 2026 09:59:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3F8A607A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032777;
	b=Ro7XLWCAi0+bhQ7PmstJQyZ4kHzD1a1l+MnZNzClq0+bABjlpFyLLCWOw25TsGQZggxj
	 jG23AlXfMAB2IXatKJAgd/CyfMq7QgNh+6U7mgGqoeR+fUw1GINVjoqPxZ1QcpvJFTApi
	 y0LxL50SapKtVr1fEFr2Bp+Xi79bbDIyYclifadu8lI1bfZPuFP4zzeIoMhbCIvC/9Eo6
	 RBP+fNbD5F+t+tg7ARY97eyW7u/6nen+kU4kxVKPQBr531yCJ1Z/WI+tqwLrkV+LgE9pz
	 NlneRKrJ/fmQN+O3aXM+wn5PuEMck1p9Cesf8WvkNlBsjwXdVxQs9ea1ehBGoGbFtIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zwHt5zrgmzbiwxmqtgoVVCSuTIdyfqgqgfM0uQQ/ivA=;
	b=b5QaiuT/w3byKtIjc+zBdyOiN4TNnC7zYZ+WS8TEPN6bfWGb2FTtfdlaVG5hQe/k/h69
	 Qby8JPIsb2ueiegxBDbOmKhba/JikCrLhntEe7OrKrmemfqr+kzv7zBg3gu1ISTIwaZKo
	 MstYU0duvJQ2hYwgdAwUbC8OQxKgdtOG4vsH05IiWcAAYLdieDlH6wikjhEUpR5iTkSvn
	 ofhUe8ELo2BBwFCuKVMzDzg1FqZUty/4CEtBguTfylh86MJDDx+j/P49RJbdmCJDD7zME
	 UpmewlxiIrpXWBq1kK1rBw6vux348yhCcaDuodemaVwXUEjIjop687N+1fN0Nu4ucsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032777;
	bh=zwHt5zrgmzbiwxmqtgoVVCSuTIdyfqgqgfM0uQQ/ivA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jNg9jMmfKKSttqm9Z3KViqHeBo0PQZn6Fmz35RF2yWhmrPlVbyfRhxjpRSBBr1Efb
	 mgssQ4EW3osONWlna6M1xEzQPUpI+IrbIs7r/RXolIOUxfDZDB/yMglx85SbNRthWb
	 nsm8oQGC3rR4+1JvJ2QDSTS+3ETOp+o48wq/0C7GPM/DfqibxeFUJX6J9+1DEOqK+6
	 HieFciJ9g3ey+tq/9Jqxc97ky22EnBGlzODZEe2FrxaU5mIbl1lggCA8cbmcbGihKq
	 wmLdiyfG7xpLJLKv1pua0FW4y/Yc7Z4APhis9Unk/G1QtmyMCMiIRX5zHqX7+dQ0w1
	 hlf9X4nxyaRKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3F8A607A2;
	Mon, 30 Nov 2026 09:59:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DAB8149D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D874480BC4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kOAaEyvHL_e2 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 057CD80BC0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L+oVv7bn
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 057CD80BC0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54U; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=Ruxk2QyiLsBvfknJsZYQcA0vHvteCtowWvXjubg0Aq0=;
 h=From:To:Subject:Date:MIME-Version;
 b=L+oVv7bn60sDWEMtUAEihqXve0YOOPxj5V0XblBXr90bDthrIQvREuVwT7v7WO+tC
 6YaTSOkLzBM5bQtkEzGQ09LgCdW1EG9VumIfNMxcEr4nCi8UY0NoJiHTV8jEtZVMWR
 rCrHE6Z+xecOQkoRazJV0JUDcJnb6sFIRsKqyFHUr1BEbtUEW71sOMxKOEY35fywAp
 naE4LkYl2Hsdo161FiKES5B0oWhm/LVmC4ydz5LWKM6F7PMUc+r7hMK2bctSSzwJgg
 4Hw0PqHQFhNq10UvV/Lq1+FW/HcSpIu2CepCpCD+sebOVMIe1dtTHSfaiPWCCCOb0V
 uG7SpGuBSZjmg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:56 +0100
Message-ID: <20261130095900.2656857-23-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 42/46] board/sipeed/licheepi_nano: fix
 genimage.cfg coding style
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - add the missing empty lines after nodes
 - put the closing curly bracket on its own line
 - remove the empty line at end of file

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                     | 1 -
 board/sipeed/licheepi_nano/genimage.cfg | 5 +++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 18bec83d28..77135cfc4b 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -43,7 +43,6 @@ board/raspberrypi/post-build.sh Shellcheck
 board/raspberrypi/post-image.sh Shellcheck
 board/seeed/stm32mp157c-odyssey/patches/linux/0001-ARM-dts-stm32-fix-stm32mp157c-odyssey-card-detect.patch lib_patch.Upstream
 board/sheevaplug/patches/uboot/0001-Remove-redundant-YYLOC-global-declaration.patch lib_patch.Upstream
-board/sipeed/licheepi_nano/genimage.cfg lib_genimage.CurlyBrackets lib_genimage.EmptyLastLine lib_genimage.EmptyLineAfterNode
 board/solidrun/clearfog/post-build.sh Shellcheck
 board/solidrun/macchiatobin/post-build-mainline.sh Shellcheck
 board/solidrun/macchiatobin/post-build.sh Shellcheck
diff --git a/board/sipeed/licheepi_nano/genimage.cfg b/board/sipeed/licheepi_nano/genimage.cfg
index 5e398eeb21..0f8fb1ee8b 100644
--- a/board/sipeed/licheepi_nano/genimage.cfg
+++ b/board/sipeed/licheepi_nano/genimage.cfg
@@ -7,7 +7,9 @@ flash w25q128 {
 }
 
 image flash.bin {
-	flash {}
+	flash {
+	}
+
 	flashtype = w25q128
 
 	partition uboot {
@@ -30,4 +32,3 @@ image flash.bin {
 		size = 0
 	}
 }
-
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
