Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C92606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Key088ku;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WKVfdy/g
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A61EC60816;
	Thu, 24 Dec 2026 18:01:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3IRDiA4apyne; Thu, 24 Dec 2026 18:01:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B16C3606EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135294;
	b=R1vV8j+QMrJpFje5O1VErwfdIdbk8DCybNhgpdY7otcnKs3A/NGvE/l+FAOqzmjcxoL+
	 neNnza1oSHDAYVdaQlfnpqa5iRl1a+yOs5lFyjjiibAeNst5f/uF2lc4+B8INGTzAc+ZD
	 5fR6ej7be9YjIWvKkGqfCzlEQKEHmVgFeRT/HB0iY2N0ab5BmHJU2mBm+SHabZMBme5Mp
	 oiu4pv4JZq7coH58kKD8bUZXOG1FRFwKaibk7Q1KhgLDdpqnCTyXoniqaRQHAzBJ2O4hm
	 jL0AWcVe+u5D3+isYPnLu/oUerPEa+jbVhSgg0xpc43khiedRznM6e7P6fvLodjAmrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=A1VdvlXZX8L+p5UkbyrctRXvDsEAMSyHk1Nd9ECCj5I=;
	b=DkMzzzi0Yl7H59jecexBa+vAi0DNlhPQtGxZ22oBMulyDHTDm52LWnaWDVuw5Tg3L8s4
	 Qc7mGD7+TH2I81KsKX6ataCi/BgPkkjVXfQjnC7QInTeiMdHhhlX/Sguwc27v8LPY5Xyi
	 a7MLHfNsS/4TAX4IsfzmpdJhcj9dAAc5L6X9PL1O8hZIZ9Q7PlSsy6U6KG9QiiawD65PN
	 8TF18ekn4gbUAzMmK6ocWB/gAKyOCNEd6WOHVosiUWCF5dZKuax4QBJkckId34HeAQKtP
	 6ChVBqDrk2zNN4PXe87BdHy8Po6AA3/fDQA/2zthucv5UpVF1wpC7sm8dUCHys/D/qA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135294;
	bh=A1VdvlXZX8L+p5UkbyrctRXvDsEAMSyHk1Nd9ECCj5I=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Key088kuuVBj00yqeLaBD7n3sNxcOj+/KmrYUjLS2VbTnBpifh2IT0fmt63zdRQmY
	 gwnqNTcif7/ut3/k7e1yaA1lIE0CuTkmIX1k5nocOG1vu+omOd1VBDrVtFMwWXwQp8
	 im12saRQk403nua5uzqKGB/C/gsH6bKE33KiIOiHes4tKgzIwC6B1/Ki7Ml6MVUm9Y
	 UdaG11YuTiPP+vcAvcAkrB66JoL5XYBLBqOJt8XDDvfvxyuz8nu9nJrfH3DH091cLi
	 k/Mk266U3PLuTZk9IZJIWaK5qr6rItGwwPEV/VbFyaXD4YKhyMcX4b+l0reALIGSyu
	 E50rMwhAmXOJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B16C3606EF;
	Thu, 24 Dec 2026 18:01:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 42F4B75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 29005402CB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tHQfrZ0pDeFN for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E3FC24019B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WKVfdy/g
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E3FC24019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:31 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn87xRewxFTWRgn87xBSUG; Thu, 24 Dec 2026 19:01:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135291; bh=BKMGtkFknMAd5aJ7r5oYgRs+7qZxTrvOy9/fGH4onGA=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=WKVfdy/gKWcSvTzPU/I8mdZe+A8B2pEx2Glza66ruJSFLMPWX5BcWyWWHiWPu+SnT
 GUhGEDML//3DVCLnMqPyGQqaAv+aHfwJ05ED0ewZaox9DkBQ+V7IvYkoQFLKpWBgky
 40pdngZT/0HKXVAlL4Likt+pAqdosIW1mT1gnlU3p+Lo5DsaCN49F+q8h1RAQYZt6K
 9KWRDJCxO2czINtOhGsl/3HYkrvQWL/4V6kBn7NeWaWnP9kRWAQq2fr6Z/OHsRVKGr
 j+3ODb1S6GscUaQieXgEieg0p5jGOkjjTdaOUH+lMxCJ9g0l1IIHwLyF4OHseS9CYY
 NvsI8dT9rKxBQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 19:01:31 +0100
Message-ID: <179813529152.2708924.10977700910809530461.br-v2-10@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHeXLLdo1OxwVjmDXR32duGRVFqz3C3j+BdioN6A9zljDmrNj0Ds+8lSecxUkDLHLuv24+XVm/SfTvryf6ZoFd5OmbhBadivIKviamhM+jKEQmW+ODou
 pugOaBAOUAggTTHrkpg9YOYEgh4WIa+T9MU8HqsanewPvmpVbfTcwFn3BpJTB2X+ASDnauGjIB9Pc+vyJxkTD8xb4jMhOZsqEWLj/iMBHk2m2/6Z7+3PBT5F
 8rXhH3sEPvgH84PbjFeT172U93Xvh3ezsVU0HZfCF2MVZ7QG4TcjSLJpvPfss3F3
Subject: [Buildroot] [PATCH v2] package/crun: link argp-standalone with its
 NLS libraries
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With NLS enabled on uClibc, libargp.a references libintl_dgettext.
AC_SEARCH_LIBS tries -largp alone, so the link fails and configure
reports that argp is missing.

Supply the search result with the NLS libraries after -largp.
TARGET_NLS_LIBS is empty when NLS is disabled.

Fixes: https://autobuild.buildroot.org/results/84327c956dc14dd9c194a4c75ef2d1940fd94be7
Fixes: 223596c75d73 ("package/crun: allow building with uClibc")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Explain the static libargp dependency and drop the redundant NLS
  condition. TARGET_NLS_LIBS is empty when NLS is disabled.

https://patchwork.buildroot.org/project/buildroot/patch/42bbf060452848cd044e62a74d3fe8115bb3a936.1798102464.git.giulio.benetti@benettiengineering.com/

 package/crun/crun.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/crun/crun.mk b/package/crun/crun.mk
index abdd4a215a..40583fdf8a 100644
--- a/package/crun/crun.mk
+++ b/package/crun/crun.mk
@@ -21,6 +21,8 @@ endif
 
 ifeq ($(BR2_PACKAGE_ARGP_STANDALONE),y)
 CRUN_DEPENDENCIES += argp-standalone
+# Static libargp needs libintl after -largp when NLS is enabled.
+CRUN_CONF_ENV += ac_cv_search_argp_parse="-largp $(TARGET_NLS_LIBS)"
 endif
 
 ifeq ($(BR2_PACKAGE_LIBCAP),y)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
