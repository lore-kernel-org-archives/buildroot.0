Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A35606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eX/qQ8NX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NcuB1MIy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DD5640BE1;
	Thu, 24 Dec 2026 00:05:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EesGFSeobN24; Thu, 24 Dec 2026 00:05:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1986040B9A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070740;
	b=curnOwNUOuZp8T0fXGRpmI38BwsaMl1PWbA9JMBIPJVK4ZWzoNNV17ziiu9DaTtUYi0K
	 0x+/8+TZHWAFUS2k9yA8ru5txAAKF8hJ/qkAgu3CRSTg0Va5wKy0OR3a8itsv6vrnYm6Y
	 J8he9y8/nhvhfsELbuZZAmS4jsHkzFG7Xc45OcBMLAuYlPf+xjxHyqmZhk+NGLtt4Z0p0
	 FfI0zOaPkUEgwjALJjZVvuJ6CzRxts/sMN5iu/z9AUI3v+JTSq7kqHKfJj1V5YwuliU42
	 2rcDW0WVv70rcA7DwT5PWsff9odrSpy7J61eJAAQ8LnMd78fujEs28Ixd7d6Hv73XwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070740;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q+EpHlgodW5lRqSFkAcyaYV8MXITydJWswYJZtYmmUA=;
	b=Z31lNc+p/0HFxt4/YqNZfNsJrOs18RiYq4AXDEbhPj6cwQiKH6wAYcBfQqryv4QSlxoD
	 S4/+SDKPA3MzjVFs5LXRFOIumFS4Y1yPwfffhjkKLH0Q/EQWUTU8/tLWFl/0L2O7/7EUb
	 GwUnv25Uns5y5HpN+kHWzyFRP9MGBf8OBJFerhrSnKPPnSiCj7jgGkBGW/a+Yykyn1Qco
	 pSve574smkz5CkZ7p9oijHL0JAm/68fAWEO+ES4Yl08qdCHCM1O2fJDhTSzRfCZHlAf+S
	 7eJPLEfvV9od9cxUOSVSR0lBGUQhts7/MIwBKZ2NWi3KKF8Z6lGFLjTC1BD/oC+/ZMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NcuB1MIy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070740;
	bh=Q+EpHlgodW5lRqSFkAcyaYV8MXITydJWswYJZtYmmUA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eX/qQ8NX1vsMmqRYdAhAQTLJ4fx8YrLAtoFCRTnahB3ZQBVvJj/oO6BI5vE3AxuwU
	 X7/V5fGzS4Ep8sJBIOvEMTIUzdVva3h9AjCLt4yDlj/MG+gtPy0KJ4FKx8Aimb6gqp
	 WYBX9eZ/j2p9eLt9YrfrbhOl4dBBe28P/qpIW6PrW1qiNdJWMXJ14wn50HOvTJCM8t
	 F3hkjluFfVkjLxtVmD5EXjJMxSkffJfxX2FKAMy+hOyuvXGssxortCrb0ZxuNk6Vxm
	 W92MB5y81jmB+wCPFyIwMImOp01EqgZOI5A4Emmri5VenPqGbRHQmh5Pk3VE3Gw6+G
	 cUDdgqK6MQXZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1986040B9A;
	Thu, 24 Dec 2026 00:05:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 432D51A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 34D1C40C4C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cS6Wthnz0_dn for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4FD0740BFB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NcuB1MIy
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FD0740BFB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:35 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWKoxqBHnkTaPgWKsxQvEz; Thu, 24 Dec 2026 01:05:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070734; bh=wrNn6DBxce6PWuifwObl7V1pKALCBKis2eoKf2hqEmg=;
 h=From:To:Subject:Date:MIME-Version;
 b=NcuB1MIyi2rE7JUcbYK1TuWLf/MWZPf2payJI09NzLnWPB8gnInZEP3vinz91gol9
 gLmrxfbEIw0hYRlNc2N3TxSke/47jszj9RrrdlcrIf7p2N0t8NR+kh3ks0+nOcuE4Y
 4rrjoioKWSfIPEgbbtjney9PxDOGjOPdx/hKbJh/HxGgFoWjkhyPU6XwRmVFybpLSR
 WrrfT4VqQcE67gj8EIBieL5vHPi7vCpdQRGXr90t8ccENq6tZd4CVBr2MoHwRVeTwg
 o1Wc1h2KtO0VioBVm1hIkskMv9LWVFK2ZgTSooONKXWzXshaBtPHYucapBcvOYh8oZ
 X3LUq3JwYmRjg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 01:05:22 +0100
Message-ID: <26f5a5f2905776b3bb95b147961fbfa34fa7f52a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDoetBzh2Ek0bM9qXu5NZ6tdbvRU9h8sdDvxeEUTFuFeEfKs+wJlkkxGfGcsLDX8uH9l9r7ervuhJM6IxKCFDPyUnAmZ0JXZ4ZWcTVwbB2qRx5Z24vw1
 inkP17u84DW+QhSGc/2TrKIdrdsvZrx0EiLXitppZv60JHyTVOh2wIsbFRA5vcrpBObf8MiLFrmIqYn26RGBGqFHUT2kMgUDcEZicfi9XZ+CP2OACGnx542e
 ro22bwWivaJFO1iKg4i7+Q==
Subject: [Buildroot] [PATCH 05/10] package/libabseil-cpp: require lock-free
 byte atomics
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

Version 20260817.0 added a static assertion in thread_identity.h that
std::atomic<WaitState> is always lock-free. WaitState has uint8_t as its
underlying type. This fails on SPARC V8, where libatomic can provide
byte operations but they are not lock-free.

Require BR2_TOOLCHAIN_HAS_SYNC_1 in the architecture support symbol so
the restriction also reaches packages that select Abseil.

Fixes:
https://autobuild.buildroot.org/results/b9f068baef2b159d74cd5b41abaec5ce94fd7ebe

Fixes: 76241e89e1fa ("package/libabseil-cpp: bump to version 20260817.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libabseil-cpp/Config.in | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/libabseil-cpp/Config.in b/package/libabseil-cpp/Config.in
index ea037f5de2..9b62fbf089 100644
--- a/package/libabseil-cpp/Config.in
+++ b/package/libabseil-cpp/Config.in
@@ -22,6 +22,8 @@ config BR2_PACKAGE_LIBABSEIL_CPP_ARCH_SUPPORTS
 	# with mmap2 for the o32 ABI on MIPS, and its 64-bit fallback
 	# fails to build with the n32 ABI, where long is 32-bit
 	depends on !BR2_MIPS_NABI32
+	# absl::base_internal::ThreadIdentity requires lock-free byte atomics.
+	depends on BR2_TOOLCHAIN_HAS_SYNC_1
 
 config BR2_PACKAGE_LIBABSEIL_CPP
 	bool "libabseil-cpp"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
