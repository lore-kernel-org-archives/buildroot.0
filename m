Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9624D606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GmJ+AxSQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OoNo2owQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 42274605DE;
	Mon, 30 Nov 2026 09:58:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2l78rivDlw9; Mon, 30 Nov 2026 09:58:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5FBA606C0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032718;
	b=FQ9FXf2vr6/EYfSMOotW+/uN8MnksoUdZCvmeVuCHpvki6CF9EVLOZo/KlqRl6aU535W
	 sjvI4AwLgewuhsSJSKSTA5n3cbWaEtZZBirX5mSJ9qCgIZ6GPAPgLqAmiXvgPplXJJql3
	 LMWzSNjgBUgGH+UK1TywmvI6SfcZi00At7r671pJiEOmXsnDBOZSttkht+OIvD+wzXOv1
	 FREuiund3E8GUVacdicLw2GJd0EL0OmCchR6XlLSk/jfQl8xfiA6I7JDWlDe0/PfADm31
	 EsYFbgaBuo7sC+CjKN7cR22S5nZdT38KA3eS9K8uU2bXurrhzM9qNKWABSKd0I0CoXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032718;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hQm5goyW9WmbhGArGvFQV+lNfqHlr+wnB7m9XX5YrqA=;
	b=nyhEZRzGmekyvY3EeaWL2ULZWd2li2x/wOfDvgPs+8cG+mlsgbmtqe29id7UWl0Qj4TD
	 qOsoWx3DUUrvCJu+O7eIlQWHWXJ2PeqDzLTASCG0y281x+FUTgy12ckYWgrJkKvDmfTrD
	 pAPG9Wa9xcoDdd+MyMj3WtkaFcFaEblUsiG5SqBQYjOXkfZDSXW/eqJKvFZ1xelcBpdJA
	 YVc8OGYGOO8eRjebP7qYgVkyxBXJdTXnd5R+uDFksXnqwS0QKs2zIyK23orKHvnuE0yRy
	 H27L4/N0JM2T1WnVe2NUjhFy8JwK/5cupsJ9j6Oi+52RsWtbR5vP5Ht9EAbR1eN0ZXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032717;
	bh=hQm5goyW9WmbhGArGvFQV+lNfqHlr+wnB7m9XX5YrqA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GmJ+AxSQlWCDvY6EDURQgMRj28E4wfAa6YWN//Yys2cid3NEQ1MRBctA5kYT0i1hq
	 G7nOxH51q9IAR7g+f7C6cLt6iBAuEzNNAYXaDmCnnvu6nPie/ZQgNXdNeFP3QPP8mJ
	 nx3TQ/wP/bjHnuomBy5bkh+1EuBjyRAuYRGPNNZHZI3RZBaNdtfx6aJrFxppqdH7Jm
	 o39plil9nV5QGrWeLBVfPCreYzROiyg0MyDyjI32y0BHVNIis1ZQfU140kh7TflCFr
	 ywAy0YWtJO7FnRg0vEpH9TsFXywjBX3VXZtxBKTmu+YHkloSg6bgmAG+jL7w3l0EOd
	 Kxr7ILcJ9zlZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5FBA606C0;
	Mon, 30 Nov 2026 09:58:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DE9521184
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C53E78074B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xy8f0rkn-ZzF for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DCA5E80BC0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OoNo2owQ
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DCA5E80BC0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dO; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=ELCqKwhhw/q4mveu0BFrYPuuErT+DIAOX09JxDBpync=;
 h=From:To:Subject:Date:MIME-Version;
 b=OoNo2owQpAi++ZiBxdWAn2fC5GHWOep1zw+i/rPuIt2PcSYUWLlwqDwJHkBLRYCBm
 a+2lWqvqssY9o11NTPlJmovFONWncAJUIyNYqVdAm8Jque4p4NeB919lfdDosW2wv7
 C+TgTQuq2WG2LrCAXdCAFL7lL8T/ua91jP6XCDiI5ZqNZUOblFqlgEzFF/SGiQBzen
 +CcO1tX0cfCFHNBiws7TqfZoSNxX45Wxc1zH2DfWT8gP4UdWwsOt93N3kiMcq+7LLs
 BfaXfktZxd21OdvCfdON6fnvJaqq1GK2cSvdv2GOCw6TsFDyrCrMvtLlllJhfiNEoU
 TXLUPfvu/2X/g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:48 +0100
Message-ID: <20261130095825.2623265-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 09/46] board/beagleboard/beagleplay: fix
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - indent with tabs

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                       |  1 -
 board/beagleboard/beagleplay/genimage.cfg | 56 +++++++++++------------
 2 files changed, 28 insertions(+), 29 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 9ee18efd17..29bc4b7dd3 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -5,7 +5,6 @@ board/aspeed/common/post-image.sh Shellcheck
 board/asus/tinker/post-build.sh Shellcheck
 board/atmel/flasher.sh Shellcheck
 board/beagleboard/beaglebone-qt5/patches/linux/0001-keep-jtag-clock-alive-for-debugger.patch lib_patch.Upstream
-board/beagleboard/beagleplay/genimage.cfg lib_genimage.Indent
 board/beagleboard/beaglev_fire/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase lib_genimage.PartitionTypeUuidShortcut
 board/boundarydevices/common/post-build.sh Shellcheck
 board/boundarydevices/common/post-image.sh Shellcheck
diff --git a/board/beagleboard/beagleplay/genimage.cfg b/board/beagleboard/beagleplay/genimage.cfg
index 4b516dc714..c6e10c3863 100644
--- a/board/beagleboard/beagleplay/genimage.cfg
+++ b/board/beagleboard/beagleplay/genimage.cfg
@@ -1,39 +1,39 @@
 image boot.vfat {
-        vfat {
-            files = {
-                    "Image",
-                    "k3-am625-beagleplay.dtb",
-                    "tiboot3.bin",
-            }
+	vfat {
+		files = {
+			"Image",
+			"k3-am625-beagleplay.dtb",
+			"tiboot3.bin",
+		}
 
-            file tispl.bin {
-                    image = tispl.bin_unsigned
-            }
+		file tispl.bin {
+			image = tispl.bin_unsigned
+		}
 
-            file u-boot.img {
-                    image = u-boot.img_unsigned
-            }
+		file u-boot.img {
+			image = u-boot.img_unsigned
+		}
 
-            file extlinux/extlinux.conf {
-                    image = extlinux.conf
-            }
-        }
+		file extlinux/extlinux.conf {
+			image = extlinux.conf
+		}
+	}
 
-        size = 64M
+	size = 64M
 }
 
 image sdcard.img {
-        hdimage {
-        }
+	hdimage {
+	}
 
-        partition u-boot {
-                partition-type = 0xC
-                bootable = "true"
-                image = "boot.vfat"
-        }
+	partition u-boot {
+		partition-type = 0xC
+		bootable = "true"
+		image = "boot.vfat"
+	}
 
-        partition rootfs {
-                partition-type = 0x83
-                image = "rootfs.ext4"
-        }
+	partition rootfs {
+		partition-type = 0x83
+		image = "rootfs.ext4"
+	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
