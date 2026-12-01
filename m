Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5284A606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 20:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AMP6nFUp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4NwLViT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AD8A608DE;
	Tue,  1 Dec 2026 20:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZmiotF_uzdl7; Tue,  1 Dec 2026 20:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 000AC6088C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796155348;
	b=pMm0Hx+0gUELqcsrCRx9s/givYQYOTZikfwD+g4z6DINhGSGMpTZPbubcxRKMzL8lP7O
	 T5t/Jh7Tjw4YpghMdeIbgxjsRyXlxGcO1xI6B89FEZ83zp9JU7gVZYeGcS6W/u6t5O4ZQ
	 0oimXQkdMuGBE9sJbWmkW/l2rHmL1ngXTT27v03aAsz7Z7cj+6dbjKuVO01DBdGV6Yigl
	 xkm+LXJxaG1Hk95OTJiSTu1XlakOqHHB9Gp1pKlQ0ciYnxxiimKNT9YNzbN0xWpU5ub8U
	 2/6F/6d88CW5U+IHOyk0U5C0TkM0XaEMA7PHDBlUk7RMARook50V+zzFTS/4TiiLBiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796155348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kCfRP6w2uHEt9v/tNKclU66Tmu0pNuyKP9v1fDih5tU=;
	b=ll+aMwXtO7Og0JmUJP+q4saDjNpl6JdvwTpwhrTGx6M2juWgp5/wyeK2iCRVNwpJajpj
	 MpAj4uZXOy3M0HpgwKnaEsilDXL1nPJ25HKEupPh40ZajUWOR8EWhvI2wv/C9GoncZGmz
	 lsVqJylOmjxPwxjNSWcoF2BwqJn8h+Ri8CLCRGRSDDKextN/j+agj57Iuj1jy/Tj1P2Tv
	 7F9ysaqZhq3stLuT2M3b2J2yB5eM1O8M31AGpzj9oTNZHMh+uUTGRrlnoUWO5kySl0iGs
	 ogONSiZPOXpcWo12VpQEkLdt16XPMV5O1uB/koEl+XMovX8Ut+Dzhc2jmbZ00pBsXwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796155348;
	bh=kCfRP6w2uHEt9v/tNKclU66Tmu0pNuyKP9v1fDih5tU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AMP6nFUpcu2o+BCvVrF+oWNXM5bNgTPfq6EKwTosppQUSrcFfKwKil4DxSM8KpsI8
	 C09qWh/oQinZLgzjWJut/v9qHTvA8dJ90WKyrNOkXaxlY8d1x79Am0IWNPJzGbCnsK
	 BLVilNgCesLN5G8F3z4MO+qBmjClhhpC6fG/8Ar9NzlfaX0BI8qpcO8VG1LmnwEm6c
	 PwdBvHyIj0YkGN+FOqmLAxqIeUUxsWTSIhU5O8G9grdLuSZ6gL3Z4Nbqpw7qxKqHf/
	 D0m/pD9ExoG3yIXvjT7RBh1KCUhtiG/wJtf6vamv4WWRGZQ8MzsOH4KohGFpt4z26x
	 3UhYUfqVUboCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 000AC6088C;
	Tue,  1 Dec 2026 20:02:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E9F14E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:02:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 840A5400E6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:02:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IhVYV3RHciCd for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 20:02:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 287D04038B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=maxime.leroys@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=leroys.fr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=p4NwLViT
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 287D04038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:02:24 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso123618355e9.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 12:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796155343; x=1796760143; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=olKw+V5b5H6fpSCqgEDwjdbRiUkBxmJ8joWRCbbB1XQ=;
 b=p4NwLViTb87YxMv6tCblMounI58QWUmCJBR1x3o27kw/t5dLKazWc31/RTJeZFOyGW
 hLcxionlWsMzmeGYonnKtfW8OThAGuec/6OB8Cvw1i6EDAqjMijPVszbt1r6ybjLISSn
 lpU6a4ZLnDf4Vbc618iqGI88Te7EtIahHb8PffbVllbHiwZAzjqYf0ZkqnmR7tFSu2Hy
 47p/g9dZBbRCaCgKQy8qjBmbhDMyA8yO53BcQ94eR9DThDVr7+uul6pGTuJD0OlaElc1
 98tZJZIFHHO4fw3voQbzgIlUGquOYnhLfwu9IIFLqKH4fe4Lo0sBmwqjDCBE6mZkyWno
 7aZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796155343; x=1796760143;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=olKw+V5b5H6fpSCqgEDwjdbRiUkBxmJ8joWRCbbB1XQ=;
 b=VPSzg3rKtqpSI8cEnrTFzhheAArzaeuYuVvVPUkXEXXlQXTZZ1smsZiBLrQV2shwQi
 b6CpCCRs9r7QSsUYL4FQjDu9UAkuhCjN+db0DfBgjnQ/sPhCzE7BQq4/XUiSlWTQnPX1
 TzLgVhbcZhb3QvJTnPo0mfdJnD+13scE33kZFao1UX1VwRl1Uhnam4Jdk2EHaE83bYRO
 DKHpGI4Jv0P7o40cTIN0HEMiiUMTQObjBjN9yKw6isoWhG0vKYnWyRZJ6Y8QE2vgbbxt
 cWLiAP9/fVcKXg5gcC5q885zbZAhxGq6PPUJdKid38AeYoqDfbBpy2DuewAOzKztFsTt
 R0EQ==
X-Gm-Message-State: APuU4Z8JxRX2WkQuyd+RnDs12NUiGF+SbtRh3Qh9KS+zJGBJz81AV/Vd
 qa5slLWWYAbana0h38tkGl9Wc7nBqdbzS3dJppno1Mf9zvOvoedP0IIyW2WRbA==
X-Gm-Gg: AZFdTZeITK3PvuPefvgL3MJf/pTQqeTrZlT2jsu73U7IQVGRtuUk1HWQlwuyojD6avC
 R7u/B+3ankCwvS3KhMVQIPe/6+QH58J759HYXwBhNTgIRmmTu5Y8DbKok28jnHDV5UYb2Pt58pA
 EB0SZV8ecylyzy2CmVzXCUY0Y1axAHdCBN8fd4A9gWSygx7WIX7oEdHyUTV2/QHNyzxM0FMjWxf
 QHyn1M5uMQH1608kyhfwMbwmYo+jAovL3RVx1olcn9b9UzviPWSkhAUUn9gC47ZIxgALxCL1m+3
 u2f750uRMfZgFnJ7StPml8SPv4uu/2jtj2s9lMNDdPpHNwpSX6cUJLKOieQxFXMvhPPidT7Lyjb
 ZxV5vIlJ5eY9UhoplRPgSuocc/fiElr2ZooWtb9SHlmegJMkp7lzXdQyGxQBxUgSPnJ8NTVLMJp
 pDIzrYuxAA/PLHl9Tsiv6xci1b4iMwdtiO7DF+5YdNigTx+L1IgW++7oJUG/I/+I4Jyd7g+cq4j
 hQ8/1WIM+QPcQc7lGnnCG08SouY89PlOK9DQb+Y9iK/Gk+L9aknd2PnWvZGdhmRpB5C4svc/4nN
 YIw3k94MBrpZ2VgraBQnOaU7IgsqiCok01AeraHVSS/D1cHtd664USRZEsM=
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id
 5b1f17b1804b1-4bb8880ad68mr753862425e9.5.1796155342595; 
 Tue, 01 Dec 2026 12:02:22 -0800 (PST)
Received: from freepad.home ([2a01:e0a:1248:bd70:6308:e87:62c1:3a86])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b2c5sm1006585285e9.5.2026.12.01.12.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:02:22 -0800 (PST)
From: Maxime Leroy <maxime@leroys.fr>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>, Vincent Jardin <vjardin@free.fr>,
 Maxime Leroy <maxime@leroys.fr>
Date: Tue,  1 Dec 2026 21:01:32 +0100
Message-ID: <20261201200218.3300504-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/dpdk: build the unit tests when an
 application list is given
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When BR2_PACKAGE_DPDK_APPS_LIST contains a list of applications, it is
passed to DPDK as enable_apps, and only these applications are built.
The unit tests are the "test" application, so they are not built even
when BR2_PACKAGE_DPDK_TESTS is enabled, unless "test" is also in the
list.

Add "test" to enable_apps when BR2_PACKAGE_DPDK_TESTS is enabled. A
duplicate "test" entry is harmless, enable_apps is only used to check
whether an application is in the list.

Fixes: 49e7a554f281 ("package/dpdk: make apps selectable")
Signed-off-by: Maxime Leroy <maxime@leroys.fr>
---
Tested with test-pkg:
  BR2_PACKAGE_DPDK=y
  BR2_PACKAGE_DPDK_APPS_LIST="test-pmd"
  BR2_PACKAGE_DPDK_TESTS=y

without this patch: https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3139129695
with this patch:    https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3139138274

On bootlin-x86-64-glibc, bootlin-aarch64-glibc and arm-aarch64,
packages-file-list.txt shows that /usr/bin/dpdk-test is only installed
with this patch.

 package/dpdk/dpdk.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/dpdk/dpdk.mk b/package/dpdk/dpdk.mk
index e624eab62f..534109f4e9 100644
--- a/package/dpdk/dpdk.mk
+++ b/package/dpdk/dpdk.mk
@@ -70,7 +70,7 @@ ifneq ($(DPDK_APPS),)
   ifeq ($(DPDK_APPS),none)
     DPDK_CONF_OPTS += -Ddisable_apps='*'
   else
-    DPDK_CONF_OPTS += -Denable_apps='$(DPDK_APPS)'
+    DPDK_CONF_OPTS += -Denable_apps='$(DPDK_APPS)$(if $(BR2_PACKAGE_DPDK_TESTS),$(comma)test)'
   endif
 endif
 
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
