Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1002606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SHDg2Snh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qno9Z4oQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C883D40CEB;
	Thu, 24 Dec 2026 06:57:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EzOaYmB7VXTm; Thu, 24 Dec 2026 06:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ECDF140CDB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095471;
	b=KTjpAUTB5DYIr/MqYra3bJENTGnBM7v8LmpPY0oxUqSWZMOfXXdszPBFDom695MJinG8
	 4jfkD1ELDBWelZPS0KysQPYNVXz8CkH8tu49CB/ZNUbUZrhwMwWq5wiIFWalqksbBUWGq
	 F5QH0wBASPSCQy46Ms/MxU43lpfq1wBhx9NDoe+XHMGPn+PACDaSxa8LPeKhxSHGZzTHf
	 WVUgEzKl/beL/5EyauziyPzooN5VLF9NgrgQf4xPxcjtOHRy0pSv02awg0Rgz6MLGuiW5
	 4YYIXxJ6/nPpXm1E0aZH/StTRWQB/tHOL5324uyA/5S59UlLGM9uSs+U+DhEgQ7jsPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095471;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5LOEn+nqhvkjXS1G+fBBcIU/54vgOyy9r4E0azaWoiQ=;
	b=SnMIKlXxcET/VfX0G25wWy9ZMgnRG4WJyxf7DE91Il/0zc0iNQb4Fyy8RXvT1R7k2g1q
	 aHr7Mwz2JbRTpIEe9JHZMNMEcJvClKkQcsCN0GJEtZZeyrmKj8GDniUCX8zxln+O5wBv9
	 BB2+LvCkv953sSg15EdxCbRZ2OMmrZW7VbktJjXXRpTGjIe/V7jksosfg5HEPTh81hA+H
	 9d59ApZJNGCqRFzPEyLspU8FHBLVgdkk63cvHYGVSgU92yeaN0cagmKwT4BahNXlQoEFt
	 sFuirCmECma12S3AuOrNLYstaS7P5gj/40ZGXyPPL2BMBK6OfJqpffOUogiOW2jGzUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qno9Z4oQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095471;
	bh=5LOEn+nqhvkjXS1G+fBBcIU/54vgOyy9r4E0azaWoiQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SHDg2Snh95GI3S5GohSQxdhkSkanq48vSdE8z5MRSdMiCCwu8lMhe0pFra/l7PdPu
	 Na8dPpwLGHlzlcb6MYCTzcy0jxs/9usgXsQveVJ1AdgsLN3pHh5oGdQxA2olI30IKt
	 2CABLAAgES8ER3llN8T4mBrmOFji4ldo8gE1601AxD+zIb9Uk6J1kT18NO5nRVxTcH
	 /sF3iY/x8pBVRJ2RIC5LDmB9n8KttjfRepugiEyxjDYg698J42f/ySyn7FD+w0P6c1
	 KnVp/9KulGHjQcdh3jhSGh6vArV/8c53uXaHkG21AbFcSrv48dx3oe0Y4J4jh0qiAA
	 R8+ok2Qn5GZYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECDF140CDB;
	Thu, 24 Dec 2026 06:57:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D3C23A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2F36940CD7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GqQuzsMY8Enj for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 42B8940CDB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Qno9Z4oQ
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 42B8940CDB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcllxIOnOiOfWgclmx6MGb; Thu, 24 Dec 2026 07:57:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095466; bh=0CWypog8m2/XEPRl+I3M0EIe4N83PMNe55d49InasJo=;
 h=From:To:Subject:Date:MIME-Version;
 b=Qno9Z4oQZKYK73hZr4+RCJYosqDel6Dj2RJE8aokDGs7RrtB5nH19DV3n1+yWSsMP
 iwVUHPEYXxIBagiye0rGK4QLCVtlonZkC4Ns6tuU2oxVPFPF98vhDDrdihiT0dD0v6
 ZTT9twIxhSmeQAZ6fDShOtDlUSqgImRRVgkI0ZODDg0GFXo8q5UY+i6deuuRT2sdG5
 dKQqWcaKObTbSNDfYx/zFg20M3YIdQnLTDDJ3HSYgT9bHx5fmWHcywCL3+5+ah72o8
 Vm6iY67kvm9OoN/ZwgIft2mEEP55W9HN0n4fFFPPUgJu/9qNRES2ZYVrb0MlkVwxAw
 bnyAX0BcVZJcQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jagan Teki <jagan@amarulasolutions.com>
Date: Thu, 24 Dec 2026 07:57:39 +0100
Message-ID: <6fdb7c7a2a70a31b456aac1dccd73987667c8c4c.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIKSwbH73kN77t5+sW2Y0YJdRMwu65syVwGxbzurIeZMo6GvzoA4MsUKXVIA51Cd13DrqifMu2nCovxk1OFWArM/ZdcGLBgDSpRXanQxYqYflwN2D+an
 oo/CZ9xnH8XVycJe2xFhLLvn4K8TFvGPhiY1qQjALKH9SU7PyuNjZzlB+2CwhXJfsFZptSrlSdXeCdm+znl3t+YltL5gW5QD/sEyBA2JeySw2qHaFfvHJ7/2
 7q282bq02MAqIirhSCYrwtWRBHJk73xqYVPRrIDEQKMhMXDvjhNIC4AAvRmHOhhM8G3HqwOPiCT8eQz5WU6eSw==
Subject: [Buildroot] [PATCH 16/21] configs/asus_tinker_rk3288: linux needs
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Linux 4.15 the multi_v7 defconfig ends up enabling
CONFIG_SYSTEM_TRUSTED_KEYRING, so the kernel build compiles
certs/extract-cert, which needs the OpenSSL headers on the host:

certs/extract-cert.c:21:10: fatal error: openssl/bio.h: No such file or directory

The build currently only succeeds when host-openssl is built for
U-Boot (BR2_TARGET_UBOOT_NEEDS_OPENSSL) before the kernel, so enable
BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL.

Fixes: 791d2ea8f816 ("configs/asus_tinker_rk3288: bump to Linux kernel 5.0 and u-boot 2019.01")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/asus_tinker_rk3288_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/asus_tinker_rk3288_defconfig b/configs/asus_tinker_rk3288_defconfig
index 8326405536..e5ab25124d 100644
--- a/configs/asus_tinker_rk3288_defconfig
+++ b/configs/asus_tinker_rk3288_defconfig
@@ -16,6 +16,7 @@ BR2_LINUX_KERNEL_DEFCONFIG="multi_v7"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3288-tinker"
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
