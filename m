Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5DC606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 14:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VZO+MbSM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=REycPxQJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 472F982162;
	Wed, 16 Dec 2026 14:12:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ff96CXuS2ZVm; Wed, 16 Dec 2026 14:12:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B902282179
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797430345;
	b=LmYZGb5YrZe9FmFl4Db8pibj0qmM6SO6ebYmGe65eIv8Vb19KLYsocPDzmejY6M2njsZ
	 7QJiQyyxvyW6Om4TNZti1Q4qIVsDdFrRxLClrR/JpiY20dkivZjVMwe6/LO7K176kc8x4
	 jBdTjA+uHrt4F0ojfkoH+H0ZXU5p9dmO8j9zDLg+ELe04k8NHKn5ptx4roPuoVB5aMpnO
	 e0hzze3qen6G/vj2sbudGVwvy6jx6hT7V3uP3mT/iEuITwzFF4w7FwIcUA98fa40Ohk3s
	 NzamfKvS9l4oARwEJEBq76+nGPo40sm/R6OZk2Rc0j77UjzKCc4v13Mw+RHYb/NLaEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797430345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YAGJPJSLuud/uIUOR2dgLnuy1y5K6U5R73jhrAIldP4=;
	b=Pkeyg0qH7g8MdwuRVzOuQp1Em+QTw0gvnp71jmLTHgy9pZXQ45KrvToxAZMXFqiSRLa/
	 AudDVIQel7ggstdozs/G8tWYBgIuAjOSgrc/EAr7Jho+/KKOMZvvml8/4QMAiWU2SJeXN
	 hpxtoHYAY0WgdjjjwQZ8uO3joH7mC4BMcfTG7sCM4PhbkKJ4/AaeMkuGYYoOc319OmVAZ
	 ORH/cAm24PS0zLV1j1ZrKEy4KgPFl1DvbRkghAzFWU7GqJQ30UBve6C9ii4R1FPYUlyfi
	 4zNg15o9sKVoHG0tKrU5zEGFQY+p8+fPDR8Gh2qi/mwuLF4KA1yYH1S7lugBgmSeAPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797430345;
	bh=YAGJPJSLuud/uIUOR2dgLnuy1y5K6U5R73jhrAIldP4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VZO+MbSMdDkcCIcxURfWBT8kJ7mr3vNrQnYdLz7httQ9wCSo9j1SUDeuFZnutpW4a
	 cmJ30Mm+B4bClzIOjxqZuv6jsoj1jqx0e7Xy2MdMpCcNWTAALalxnW3RPkP4YrwHYh
	 S4YtvI+Ui+52gewz8tHusVyGbSeJiJUR8EB7Qui3X/MeHqtJbiFy3lkLN9R0Qfcmak
	 CMd8VtKvSPcOeyIvNFyo97vuY2Q8FO7l2ZvgKzjGFUzCxBpZpOVkVaFlBP/PyrIaZv
	 Wre+S2xnXoojYlqgP4oWXjDpGv6Kp9GKTd+3iQoY3hfstYyzvxIWo6qcNRz2UwjTvr
	 YfhWRJ+sPP+3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B902282179;
	Wed, 16 Dec 2026 14:12:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 85A38111
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 14:12:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6B5CE40150
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 14:12:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id paMk_HAV5VAk for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 14:12:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6A0BF400CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=REycPxQJ
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6A0BF400CB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 14:12:20 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id dpjux0vP4V5J9dpjuxk976; Wed, 16 Dec 2026 15:12:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797430338; bh=cXMqGha7HvNMK+/7kZzL204l7hPYtCuAgT5pMjb89YA=;
 h=From:To:Subject:Date:MIME-Version;
 b=REycPxQJcHHXB4f4Iz6eO4FQ4rWBlaZ0rAnxNbojk/uhKn042bdVr1ofGe96+hJV5
 +HFusa1RfRnSimWAhQFM80cQ3tBjnarUciqArIJ/untKVuHCseXUBYzFb5X11k7BPq
 4M1vNEK+BTIAhwtLA//oCkAUNdK9boTyyNRARVFGcR/IKsj8Q/1p6gXr0OwQv1wcEJ
 Sjg/hV4nYtgC1AJdDDnAJwpYNdhLGoZRVaZfyyza4FL4Yde3pdhPkPayW89AoXF3A0
 kBeTu52SO7uFn18cmJr+cqwGAH389ib/xf3h2hrjq6k2FVaVlwWSNPqTv5qPbOZzo9
 FDUXwqvpJpr9w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed, 16 Dec 2026 15:12:18 +0100
Message-ID: <20261216141218.2355206-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfM48FW6VWgozuJfLtpaJS2OwPThB9PUYQ5zwS4l8eUfFjL2QKu3Fbtolf+aVbpej8sMDmetu2H7mhINJroYkqhurdQuilnWMhcUq7RU5nJzGNL+qq8jL
 qH01VYkSLSq7Hy2ozVLoLXOuplCdpIqMmOTpw3MOG6yeQlBfJuLfD+mv5XsCK89VDeVsn5Nmn9m+r8wA+odQWOI+erc5iDXKczhfsXGyqH9d7dLxgYXJSzQz
 +gzDQ4mckGMdCyUL/euXzGQkp50URYK69nUwkrBaC8BXe9jRvzyqgy/FxQDQsQnLKdN9imDq0sxFl6GUyLuyaA==
Subject: [Buildroot] [PATCH] configs/amarula_vyasa_rk3288: linux needs
 host-openssl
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

The multi_v7 defconfig of Linux 6.18 enables
CONFIG_SYSTEM_TRUSTED_KEYRING, so the kernel build compiles
certs/extract-cert, which needs the OpenSSL headers on the host:

certs/extract-cert.c:21:10: fatal error: openssl/bio.h: No such file or directory

The build currently only succeeds when host-openssl is built for
U-Boot (BR2_TARGET_UBOOT_NEEDS_OPENSSL) before the kernel, so enable
BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/amarula_vyasa_rk3288_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/amarula_vyasa_rk3288_defconfig b/configs/amarula_vyasa_rk3288_defconfig
index cf99702d0c..f26d55674b 100644
--- a/configs/amarula_vyasa_rk3288_defconfig
+++ b/configs/amarula_vyasa_rk3288_defconfig
@@ -19,6 +19,7 @@ BR2_LINUX_KERNEL_UIMAGE_LOADADDR="0x02000000"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3288-vyasa"
 BR2_LINUX_KERNEL_INSTALL_TARGET=y
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
