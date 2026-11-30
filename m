Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBED4606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YOCPd4eE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=islFAnMJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7B8840626;
	Mon, 30 Nov 2026 09:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jn9442jQOxCX; Mon, 30 Nov 2026 09:59:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CAA8B40620
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032773;
	b=S0iR/aEuSBTdJLFw3zqbzorPCTdotXOYTusCXKdR3ncyO+VjJ1a80PNLI5jppuaK4Lwb
	 l6cx4GeqgXBidGb4utbYjlSGZCMHkTm8BE9ASEWZbT6teMmVMOlzeqqgVVvnlX7nGbWnp
	 UnVq/q+LnMAHe8xGV11F0Y4f4W5KUS3Wa31Yyi9kIAZ9+qZ+R3LNxyW6bdeXcjLHInKTK
	 UkMiL2yRHXIvyQLioFJtesl29KpN1f8QhjS+VCMVGT+xO9rCuGorbVB/ZjN2MPOifqq5w
	 iAR7b3WOlwB8Alt1yxtwBTnf4lChpx5DYQH0D6p/c3xc1YEz3ryNj24YMtJnbBC1+Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032773;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Leo5KSetahe82fcGGs3ghgX6e4I6Pm7Kwdj6xhlDqPA=;
	b=K74UwkoaihxUXZCkXIQm+7q9L4oySNHb+l4gpEQZXYYWvXJ60VOWBd5dOl6PBcI962Wj
	 smexnqO6qp6u9GaKXI5STCyLcLPH4eUGGbfeEk5HtXGge+eH3YAH7s+hnWW8u5OLIhEF9
	 /hHaWkr0/xH9pO81tWdGgqCS7ZEbaTQNdNf33/dXx/KeoMoJxx6OE62Y/csr3bwhRMJ62
	 AAhFVaUBarCo/Zih9j4tTlHXx5+1IIrpotF+wFwkjK7bnXDTPfM4hI/dRHollUA2K5dRe
	 63knzKfYDOUHB7Npigc3C4t7YKeG7DqroSJbOr8AM001ERqYCbzJccCIXmLyf1qtH3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032773;
	bh=Leo5KSetahe82fcGGs3ghgX6e4I6Pm7Kwdj6xhlDqPA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YOCPd4eEWyEJVi5ksgI+fQPHSihRSi8SxwcleqVFkgxqprMuvBriFJtQb1HZS6oe5
	 Z6dKX6ZM+dfmRck516a58FKuuJu3kfX4yIy/q7hs2j35+DNs3p8YsLvu3RGYOqiGIG
	 Oku0djg585ozZBu5bcvknFOyjjVoHpXJ6BvjUM7KHGYO7g1dvlk9H+FZpgN9C2DXeL
	 +jYXgEyiifR+oRoJ9UU9fHB/2+8aqsRd+D07SiNGVeNlQmDVv/MD0C8geBlguEzwL9
	 HTr8wnAp0nSEcNO6YBpNYv9wkrHY7+uLQBNTw69JRNqClR5bhnnJM+tA1uoqMbfTEA
	 pNDYDK1/WhvPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CAA8B40620;
	Mon, 30 Nov 2026 09:59:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B088C373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9559260708
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6OK3BR2sohyF for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6518D60751
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=islFAnMJ
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6518D60751
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyACxu53z; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=esEgRiQLokfG718moX95qrlQqHEA2WzJCZ7EOef5pGI=;
 h=From:To:Subject:Date:MIME-Version;
 b=islFAnMJ5K1fjR38qf/pdMjSTnxfE4DDa+8AprN/nipSbUXoKhiHb4vXeJHISFAU7
 yWuV7R1GCOH3PYgYN5Fcyk1OizD94fzxE+Diirt9Oj+xHGrhWtmAF31g7HuvXft8eT
 Xg5l2kFxc0Q7JuWuuIm5VPRM+4jGxohq//748X2gBQHhvFZcvg5EHudfHoZOB9GR9t
 U1IFpr0jKi8pH6PbTzUI57orxac1bNhxjUjpyoCCPB1StpeYCtgwPNuo8c4UncRlXC
 PdAM2v9Jx9797PXc8IZZ6L3KBsGv8whyuQq5AkGqcP5STqDlLqmtJJyQMQqlSRsQGW
 07zzM18zSk3mA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:51 +0100
Message-ID: <20261130095900.2656857-18-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 37/46] board/qemu/loongarch64-virt-efi: fix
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

 - add the missing empty lines after nodes

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                          | 1 -
 board/qemu/loongarch64-virt-efi/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index ad5acb1b7b..cdc2468d80 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -39,7 +39,6 @@ board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-sp
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
-board/qemu/loongarch64-virt-efi/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/qemu/riscv64-virt-efi/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/radxa/rock5b/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/raspberrypi/post-build.sh Shellcheck
diff --git a/board/qemu/loongarch64-virt-efi/genimage.cfg b/board/qemu/loongarch64-virt-efi/genimage.cfg
index 24b9a8d943..50497de8b5 100644
--- a/board/qemu/loongarch64-virt-efi/genimage.cfg
+++ b/board/qemu/loongarch64-virt-efi/genimage.cfg
@@ -3,6 +3,7 @@ image efi-part.vfat {
 		file EFI {
 			image = "efi-part/EFI"
 		}
+
 		file vmlinux.efi {
 			image = "vmlinux.efi"
 		}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
