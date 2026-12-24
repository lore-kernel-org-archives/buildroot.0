Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FC3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qIuYzNXx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aYMKiQqj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EDBE40CDB;
	Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZVy_QQtfYvKF; Thu, 24 Dec 2026 06:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 842A840CDC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095441;
	b=QVUXOHYT3oZG/8XQYID/v91S4vp07+X4MqzfdzqljBP5xde0gMlKXjGIOO7Tx6uRNGOH
	 I4qG2sjX7IBFG5MlWWK2af6yOgwY/j7R6+TAPh79+fl1FRx93MJLJXxR8KQaextmPRaWl
	 3B9BSofCZU4c3G3JRC/mV0I76g1KnJH3xMDKHJ757wblehGzpAS6ytk2HqR+rc6Ub+buM
	 ZIaNgZLwu/cwerQ4U75qVvokj+2PIdHAPWPKNFqN51/wC+MIF5hLxXEM8x8eaeMwsLbeu
	 xNNIrD47rGC89o5DEuXj4XBemrs8eCZiFkBUi3jfpSQ2ocJ+ndZMC13bshJss530hdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nbca8KhIbtMFaR+wLBMuPpCURrex97Xv8KGSLyKKBQI=;
	b=T3+jEnTIFnEq4H47VInAgf6RHObmxCpZ7LdI07wxI/HzyPCEA4foKkOWmJnB+TuuYy9o
	 I7p1N0u8WvtprcAe95yL6+LUfFstCxUdc3j27MJtkUWEtY72e2dS1Mjy1hEEFQI2GQteL
	 l/q1S431o+FKIo+6u0nGojuAGUtBe3aak3k0IU2ECxPKE1asRwPsSm0SkVQud+v9Yu8Tx
	 8kn7nXDIsIFMaTECSWc2lvEQAjGwC0opKQAeDfcfg9ybXPzKQn59SAJBNICxbZ1vIGMAF
	 HcZybVO/Mj/p6oBtiO+Fp0juUGqFeLVdQEK0EyGg+H5NTMvGG2st7P4nw7NFluqM9vg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095441;
	bh=nbca8KhIbtMFaR+wLBMuPpCURrex97Xv8KGSLyKKBQI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qIuYzNXxwhY1hhmd9tc3GsvlEPFZ8+sUsBpKColIfTO/e8D/JKM9aVfMSJ0oQGFNB
	 kVCJF3HcgVgGGi8XmyuttDj3HU7j3zHlBTu1YCAvypHDuoSuwm6mUUGisk7u2fpfyU
	 aHNxIZqx/4JMq1F2nKt833T81JC+C3if7ayykqPaQnfENZPOvrRMUKPplhU8Kws/j6
	 Ritur1FNFo1St7K5nuOVqGJbH5KPTgh/CUpJ9NHkKHIiM/lSgvBZeBdHT+2rkPwDCB
	 J0OZzM7WZb+Zfvs3i3pnLBD3BQFj3/Av2f01qcbCcvhyS7Roxpx9QBK6TM+EXNz6up
	 KSwVdHtZNHr/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 842A840CDC;
	Thu, 24 Dec 2026 06:57:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C78D72A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ADF94401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g9AAVjrUp6r1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B265E4008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aYMKiQqj
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B265E4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gclLxIOKGiOfWgclLx6Lzt; Thu, 24 Dec 2026 07:57:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095439; bh=8UluGtWXVt/uYVDQFk4N29ghHI+Cd6PFUUXhm5775Yo=;
 h=From:To:Subject:Date:MIME-Version;
 b=aYMKiQqjXt7YvVgG/VXfa8Ay3ET2ZixtsZVr71ir/rm0squHcOnFCmOfO+ZRmDvaG
 x6LuvfYP4it5uZ5/1IVLJjhN4HQZc0YQwm6LZJqGaaFQNOmvL7WuVioSW+EcgDF2ZZ
 mohwjqaEoEEev1HJzCz/1UAq5wAmKR3F0ScK90u/xK8c/LPn5otzQ0bRbR8KN9nRm4
 Jf3mGMZIsUY3bXgbrStqp8BaoweivbYOLWv4u25zHIemKLsxXrNZyXUwQW650/GBBE
 T9d94G08Ie/4tQvhk5Q1chhp5HbiDyDbcviaWb7GWDWmD2vQyI0NnoHmKTzGfCQtxz
 uRDu4X7UdmmiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:57:12 +0100
Message-ID: <0b59b3db18ccf897cb5734893ae7334e5ca215d7.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLHGXOa3VVhqZPxacOtiCY6ZYaxgO1yvXyWyWwx3tJ7opIhqvA/4lAQUdwZ4sNSYKZmGE3FMcdYCsUbiCQjya3QHyE7yThrdvbF+caEZfxSdhwLPoXwU
 he/GQJ3hk9uk7ngsEEwLmDL2hrFlsP1kKqSw/JUsOYimfRDkf2Ej2aoaIMBXE4iFYHnFnreP/RJXgW7p9xfmQduIyHqnAdKEd0BQHDDayANPm9HA9dYOsyKr
 SlTe6TjSnErGxgXJB2+GBbNfYD8gMWxT+Hg091YudAk=
Subject: [Buildroot] [PATCH 10/21] package/rockchip-mali: provide the
 DMA-BUF heap the libraries need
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The g24p0 libraries allocate the buffers of their window system, GBM
included, from the /dev/dma_heap/system-uncached DMA-BUF heap, which
only exists in the Rockchip vendor kernel. With a mainline kernel
gbm_create_device() fails, e.g. with glmark2-es2-drm:

  Error: Failed to create GBM device
  Error: main: Could not initialize canvas

So build the DMA-BUF system heap in the kernel and install a udev rule
that makes system-uncached a link to it. The heap is forced to =y,
since KCONFIG_ENABLE_OPT leaves it alone when it is =m, as in the arm64
defconfig, and nothing loads the system_heap module. Without udev, the
heap name can be set with the MALI_WSIALLOC_MEMORY_HEAP_NAME
environment variable.

Tested on the Rockchip PX30 EVB with Linux 7.3.9.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rockchip-mali/50-rockchip-mali.rules |  4 ++++
 package/rockchip-mali/rockchip-mali.mk       | 19 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 package/rockchip-mali/50-rockchip-mali.rules

diff --git a/package/rockchip-mali/50-rockchip-mali.rules b/package/rockchip-mali/50-rockchip-mali.rules
new file mode 100644
index 0000000000..6397a2be99
--- /dev/null
+++ b/package/rockchip-mali/50-rockchip-mali.rules
@@ -0,0 +1,4 @@
+# The Mali libraries allocate their window system buffers from the
+# "system-uncached" DMA-BUF heap of the Rockchip vendor kernel, which
+# mainline kernels do not have: give them the system heap instead.
+SUBSYSTEM=="dma_heap", KERNEL=="system", SYMLINK+="dma_heap/system-uncached"
diff --git a/package/rockchip-mali/rockchip-mali.mk b/package/rockchip-mali/rockchip-mali.mk
index addaa5f528..703ef5bbd5 100644
--- a/package/rockchip-mali/rockchip-mali.mk
+++ b/package/rockchip-mali/rockchip-mali.mk
@@ -214,10 +214,29 @@ define ROCKCHIP_MALI_INSTALL_VULKAN_ICD
 endef
 endif
 
+# The libraries allocate the buffers of their window system (GBM
+# included) from a DMA-BUF heap, /dev/dma_heap/system-uncached by
+# default. This heap only exists in the Rockchip vendor kernel, so with
+# other kernels a udev rule makes it a link to the system heap. Without
+# udev, set MALI_WSIALLOC_MEMORY_HEAP_NAME=system in the environment.
+# The heap has to be built in the kernel: as a module, nothing loads it.
+define ROCKCHIP_MALI_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DMABUF_HEAPS)
+	$(call KCONFIG_SET_OPT,CONFIG_DMABUF_HEAPS_SYSTEM,y)
+endef
+
+ifeq ($(BR2_PACKAGE_HAS_UDEV),y)
+define ROCKCHIP_MALI_INSTALL_UDEV_RULES
+	$(INSTALL) -D -m 0644 $(ROCKCHIP_MALI_PKGDIR)/50-rockchip-mali.rules \
+		$(TARGET_DIR)/usr/lib/udev/rules.d/50-rockchip-mali.rules
+endef
+endif
+
 define ROCKCHIP_MALI_INSTALL_TARGET_CMDS
 	$(call ROCKCHIP_MALI_INSTALL_LIBS,$(TARGET_DIR))
 	$(ROCKCHIP_MALI_INSTALL_FIRMWARE)
 	$(ROCKCHIP_MALI_INSTALL_VULKAN_ICD)
+	$(ROCKCHIP_MALI_INSTALL_UDEV_RULES)
 endef
 
 $(eval $(generic-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
