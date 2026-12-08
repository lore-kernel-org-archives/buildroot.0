Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FFC606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 08:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QfYUrn7Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=dL/v+VM0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4997D406BD;
	Tue,  8 Dec 2026 08:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OXU7wqtoIS9H; Tue,  8 Dec 2026 08:03:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FA9C406F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796717034;
	b=I5UfK1e8QH8MqXfvaJiqYXSCI1eCOO2YZLCpmHEiLv2rkxvQLLyhFXmUZOrs5tuzQFPV
	 K6uQ7LHdylcKPQ+Of+pV9J/vWj/rc7m8eAkctQX3emzITeMR1qK9UuJo8U8toIvoPjmsQ
	 f5PUAuhcz/mwYFQmjvB91wH9re0nXSpqmpWZ7Gv0KRAbCBgULKWi5mvm7Yfauo21BgMy4
	 iWNaY4G/54b1nTAlI7P+hrZ2ykNSC7/zV6GZFtKscUwWZkR2HPdlllKbOaxh7rnkBA0m3
	 YbCeKP0AwFl/CII7gnfwr26YHcJhiLBq43hpBcwRi35v/dlACZ2K0inZha34X56YNyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796717034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dlq9Eg+L+QdCjzY1h4IzB8mgYqBz3cC/KtpDn9NKuF8=;
	b=W7pd2HDslBAhio54/uCjUaiZe9X7WPjXHer+suYt/RTWgzbEZBOSkYImuRX4vNFKosiJ
	 1wWV7Aqz6uF0nxjIAET2q0DiFo4xTYNb+hj1TMWTjEOF5TpXXQ4xQQiM8zj4hTAc0wYZw
	 7fRehJPqc6R+jh583KJjS/F3JeYKIJ85NsOZUY8Vkr+5Hdd4o67T9oCIN0MP0cdKvKIKZ
	 kYoyTIZ2v1XvV4dADJnsRsZfmZoe346Lku41PviQa2U8+ZIno1hgHizzgIbXG62XdYr+2
	 Wy99P/ld8jgQmILuQtwRfFCgiZWXCMLkS3/FNtbg7US+VvG79RIfJ/P2AWKFDDehzkQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796717034;
	bh=dlq9Eg+L+QdCjzY1h4IzB8mgYqBz3cC/KtpDn9NKuF8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QfYUrn7ZJosXOHjTbCmFzL2R0W4PwjJTKkF+/yMpjeghdJaU5kexpSmYv9Yq/11rv
	 lTg8LDNlJLijgFJ/9D7AWh6FSFj+HRMytKhA6Nt8VoCc1PcHhmtgIqvehcBTvKWQJp
	 4NfTCPQuR9UyGetX6d3QmsgWys7cGneNYnwiN+Ws8cD0I+FSCqi0v0v5Y2CLn8RRyv
	 X2IqUOfVxw7rfrilZZ6CQQ9X4gjxGkDMuKlB4rlg2sFjK53tihajUK5v2ka4G+91fX
	 by6RbRNJMOMDQr/vMhLshiqXYpxoxp8BSI2B5MYLVIVOrdEVDIj0DX/WvgZQXy7rsa
	 zTX/B46SG0BoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3FA9C406F5;
	Tue,  8 Dec 2026 08:03:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E6BD49E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 08:03:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 147C880E18
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 08:03:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id avjJJ9xh2V4T for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 08:03:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 355B080E14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=dL/v+VM0
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 355B080E14
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 08:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796717016;
 bh=mYYNSph31qwu/f/ioyn0ZSpcIthcQ/XomNO+jeziEJM=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=dL/v+VM0r4KU2r62AponamgtcMBFUGsBtg9cwlGj2ofJVuat47Jq60pcjscjIQU1/
 WDjNCUcioM9XFWlIfkuUI4HBdONwST7oPnYQf8NNaw8GrBvdNH7iCs6k8EZme42FCb
 pkX1EWUPDo2+cfkSChOXx7c4qnCmDMBJvVl0WivB++4slCwgTBVFvhFERgydKJjbt2
 BeDVohHCS+3LHrU5kOreNz+yebxq4yD4DwEZbDmdqBxDa16v1IVX9vym3kaaZe/Szi
 L4t3+sLCwiuS/qpXA/zlfqd6K5qdVI3n/yKcrRTyHj+EbZYDyFVOE9eVs9QBp966qb
 vCT6CFjOc2XrQ==
X-KAS-Sym: v3:f51bdf72230551df:K3Mj/kvVs3GX1+8wHpGuuMPO2cs91UwNleu7rnEHV+zkQ
 jKkPgL1FpbSiig0XitYX4phzxvwVYUE9i9hfEtTSCSQ8UzqJWMVaUazLlLC2MogP6PCGdOXDM/h
 JiBi1H4G4beeEYWmHHPqc2ADLsp0cJ/+XUWHVu5STvVmS1iW+ZGjl2qcsbI/1P+JSUS8fPslhpm
 5XN0yAzw53krfME2EdFe7PUIVzQpe4B6dYDgvv+7s9hssGXi/vabtiSj+E2nZ/7r67glA7yI9f3
 0qeN1JtQ/NJwi/6EZQGnUUjz1E3i0zWL24HDjVqKH5dZHVkHVXMMs6jnneWshdNmB0qNUqhw==:
 I63a2+RMYuZhMahUo93tjgA+m8PiHu7qIxNEni5+dwh2RVJWi6vcjhT5yH+eqqF+AF3iKfr6PQJ
 AOfzIxck5qhy4hMxd0vP1aOQE2IxCVO/7PhZC20GONx4bPzDPSofHPJVegGsK21Tzc4BQmYqkEF
 dMbor1RDMMroEk3S+snGpoLTivIPdK+fy7/lFGdIAC4rv2hqKAJMh0Tw7j5VmzJ8dwMStxRUirj
 u5rOiPOvIPf87EIE0HLWeb+CfvN4noI4pgl0vv4U3XtO4Ze6YOhrmwE7o4mkQOlvk13OlCyjf9C
 W1ZjMj40wBrBx5BJ3yceF6lIKqLEkPkEbwyA0ipfzjwSNl1OdxNOFDVzeFVCYhAWMzJ2WinRdFT
 1JHoEXI3U75q2w8Sj9kcGgozRMHd1Hl8w4ArnoI26nrpgG6hIz1Y59c9Dt6mrFBsm77NBFfuTfj
 X74RXoSC9YH8k/ZE3+Pp0WSx6tX679tBM5Rt1jEm14YZM381AehDcNosUiwbZ3fLv0DLd2dM8B+
 FdAeVzykKVkn7Peqz09mxyTj5bj6pelBVkTiYt70f/u4EKE+WYeNr4AFrWuU3tTLPdiPIXJ0cZQ
 WiFo
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 38B8FA4C5C67
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:03:36 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:35378)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xaqAi-000000005Lm-0ocX
 for buildroot@buildroot.org; Tue, 08 Dec 2026 09:03:36 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 09:03:35 +0100
Message-ID: <20261208080335.3655755-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208080335.3655755-1-bernd@kuhls.net>
References: <20261208080335.3655755-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 2/2] package/intel-vpl-gpu-rt: bump version to
 26.4.4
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

https://github.com/intel/vpl-gpu-rt/releases/tag/intel-onevpl-26.4.4

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Series passed Gitlab pipelines:
https://gitlab.com/bkuhls/buildroot/-/commits/f3f347156b0d3d2020826144fe7cc0bc2fb0a23d

 package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash | 2 +-
 package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash
index f3f0e4f6cf..f00afb9eb0 100644
--- a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash
+++ b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  7f791492a8ee789240f6ce0021a8c464d348d28437905d8178c50ecc5fb89578  intel-vpl-gpu-rt-26.4.3.tar.gz
+sha256  a11cc8e32b5b708fe5bc9e2152526c79a143cb3906c7a81601eb713879c81d49  intel-vpl-gpu-rt-26.4.4.tar.gz
 sha256  c31c3cc5fd66d1250dbca1c3d9011a9f874537442ac71c8de80f2f0fed13f297  LICENSE
diff --git a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk
index a0f80941d4..06610b7a9d 100644
--- a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk
+++ b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-INTEL_VPL_GPU_RT_VERSION = 26.4.3
+INTEL_VPL_GPU_RT_VERSION = 26.4.4
 INTEL_VPL_GPU_RT_SITE = $(call github,intel,vpl-gpu-rt,intel-onevpl-$(INTEL_VPL_GPU_RT_VERSION))
 INTEL_VPL_GPU_RT_LICENSE = MIT
 INTEL_VPL_GPU_RT_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
