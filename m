Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319DD606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f9Tyg/yG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AI7JJ39k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B61940CF2;
	Thu, 24 Dec 2026 06:58:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a1PHvCBuA300; Thu, 24 Dec 2026 06:57:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 63E9A40D3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095476;
	b=N2gV2RKup43Zd7HVErDIY9FcMizU9YRGOdlxUcWiwnRGJwdGpDiIvTd2mJvzH+oQY2om
	 l1b8WOocs+zuYT2b70Mr0+e3/6POVxGR/KGVgahgFIZGIMffMD2Z+1VVdGry+g+mdoC93
	 IsFGRwwkq93pBinh9Kzzb0+eiInKHsZKrSkTLOXK8exgdWeVJV4Nv0RW3eFhZUm0wbRxh
	 Agu6TtImyDp3NU/kAHFj7x6BgZi906XTdZQhYToZTpjp+nGG/yOIg3iSd58e+rzNo/Psd
	 fcfXcbIuPXfJanwxchBNo6DrWcWGj/WriPzSjnfY+5lwe8i4xHbFLIxKDfdEsrW+pRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SWrmQ1iChBRd30HO/nZ4hiRu0DP/WbkgFVLpWsWgPuM=;
	b=TlfWYzvH8uRcmQX5PrCgX/K3WoB2i1rPMskubf/mZXVYVi4WdFEgF/Tpvq4mnxkbQh2H
	 qAIke3ksiVjdLpu2txSHD0Aq5afTAg+bkHX81HnJig7A8sKwq6hC30l640qiP8mY7ach0
	 G7RJC88M+Hpp0wvezByqxsoxiYu+qFnV1DfK8lUbwLWwq0RSAL2OkQXXCQT1kAynYeI2a
	 WXlsK1ieSMY1vHRecuTcREcCJ/ifqSSusVNp4XDpDCUz80eZDAN2RxB9783CEZXoxPE2v
	 TtNxOIw7sXckRnMLK0+y+wRKFeIOYZWlAn+JuJZClXekCogq2lNWiP17UKUWUHc33nw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095476;
	bh=SWrmQ1iChBRd30HO/nZ4hiRu0DP/WbkgFVLpWsWgPuM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f9Tyg/yGawu9GoJsBpLRhzbSAD2m1t0Aux05m4RaFZMAC07KvcRydQTa0jjfZ3O3K
	 fzpBeqtjXXAKaNPSSYqJ690wEbOQWRWfTfSO6lxiRuUZmlLTpRhafO7Mhwmp92zREI
	 j8NMHRPX+/x8XVoIi04i0Y7zrHUsCRbaOmbupzsSg1lQnZK3PrqTSGsMXdeV40sHMt
	 wmtwKxdsprR7ZdVKQDSRaU494vOiRf7Qrw6Fp//qpnzD/5RAiA6AezpAzwSPn6q8y8
	 SzLS21VvJBdMzADRHX2orkUohiSHNoo5KXYfqqxXtnQROwmHSzOPXixi7n+Q6PeA2V
	 e5Rf+9SO2wogA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63E9A40D3D;
	Thu, 24 Dec 2026 06:57:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A18D2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 00C3D60B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z3VCtg45OMKV for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 064AA605D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AI7JJ39k
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 064AA605D1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:48 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcllxIOnOiOfWgclox6MHk; Thu, 24 Dec 2026 07:57:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095468; bh=2zOSCTRIZyfePHTfGPD+4NhtpmoUbBg5tzOcKz/6AJY=;
 h=From:To:Subject:Date:MIME-Version;
 b=AI7JJ39k0UZ9KKtb9VhOQYB/fle2qja6/1OpZQoL7HTJRsPLIcT47QxOAxyPk/AZT
 sh3XsWlF9SqdJQ6ZD35Wh9ixp8K7KUHdQoFTv6G51GbCC3A6mJEtTLHQE5m5WXEJ2A
 leH3+U9Shd2NOmqgJFLboRtSLsJZbkv+CGjGjhzLMkgGZ8lnU22YqtuW1RxFtbrJTx
 jFKgTkwdsf1i+QB7ZBMuIqgRm1OunOOHmYWxOxyDGt4LHm/uODWjS6TlbIe1rjqQMx
 KvoTMAILXQY2Q7iVXsEnLi15kTZsn3wVa5bSoS2UpzdVSeAVgxGEWvzyP/O71V26iX
 rmTydjpGLNHgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jagan Teki <jagan@amarulasolutions.com>
Date: Thu, 24 Dec 2026 07:57:41 +0100
Message-ID: <06cc9a0be988e1ebd617f59ff8c11eb3009c8c2c.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJm4GyPApngeKqUvH4WhD1L/pQWhy7uvg7ER3kZbg0h5MYzj5VH9e6yXpjHLthW+sy1NFSJ0CyTQHUkd/hHMD5ZZX7kpws+HwLjFDJqA/zlOkalt6XjN
 rEFAXqgGK3LJzJThBbMqFTPLVd1OoU8r121uSrwlR7TNMPCD5L30R3nPlClIBHXQpF7ijID6IUB53vcU4BEH2yWkQffn9+x+7Zyent/TNAl7RW3HpeiQv7aD
 cSgRGfU6qD10IoeUUY5iYfjrisKAKCJAS2zuxi07O7Fn1aqwsHYaYzI56uP7C+08IP24niIzlufzA7d8xNgB6A==
Subject: [Buildroot] [PATCH 18/21] configs/asus_tinker_rk3288: enable the
 Mali-T760 GPU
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

Add the rockchip-mali libraries for the Mali-T760 GPU, that select
mali-midgard-driver, the kbase kernel driver they need, and glmark2 to
test the GPU with glmark2-es2-drm. eudev loads the kernel modules.

The libraries need a glibc toolchain with C++ support, so use the
Bootlin ARMv7 glibc stable external toolchain instead of the internal
one, which also drops the kernel headers setting.

Tested with glmark2-es2-drm on the Asus Tinker Board, with the r18p0
and r14p0 libraries.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/asus_tinker_rk3288_defconfig | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/configs/asus_tinker_rk3288_defconfig b/configs/asus_tinker_rk3288_defconfig
index 8cb76db499..5eb868b166 100644
--- a/configs/asus_tinker_rk3288_defconfig
+++ b/configs/asus_tinker_rk3288_defconfig
@@ -1,11 +1,14 @@
 BR2_arm=y
 BR2_cortex_a17=y
 BR2_ARM_FPU_NEON_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_3=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/asus/tinker/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="tinker-rk3288"
 BR2_TARGET_GENERIC_ISSUE="Welcome to TINKER RK3288!"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/asus/tinker/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/asus/tinker/genimage.cfg"
@@ -17,6 +20,9 @@ BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3288-tinker"
 BR2_LINUX_KERNEL_INSTALL_TARGET=y
 BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+BR2_PACKAGE_GLMARK2=y
+BR2_PACKAGE_ROCKCHIP_MALI=y
+BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
