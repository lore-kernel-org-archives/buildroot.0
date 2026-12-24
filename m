Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88480606A322
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Piek1YXk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ctFFi35C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 570C160726;
	Thu, 24 Dec 2026 18:01:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8sWKSyygtE5g; Thu, 24 Dec 2026 18:01:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4CE4E60876
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135272;
	b=UlrouGCSdCg809TpV03lsUVVBF7FS7HxP0EvQxxy5OkA52Wt7UPMeNvNEXAwjms+DfRL
	 IMwVDTl+auy41hjKo4CvWMEw+URyFGk5HBkJn9qklpHxRuy+GMmXJrPr0WErpw/4+OW8U
	 GYW6vWi0W/2RmyyeeVE5bpRJmnuNFNbcrBMXginNamUBiXfxwOIyg6wl4sSzk+yd5Ey3S
	 iH1qWstTHJyjUS4Tm/J0J00grvYynHs3633nbPFVPEF1lIJ76ldB7fM4myOzsSciM3Yjv
	 CfWbNGxUQHTmKe23fTYogpdCcuFlxGbzhhVzdc0+cA9v3VHo0a6wTwIQhYEHl1dXOiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YW2DPUEvbhaY04aZNfS0Wi6EQ6Sk83jWhZ/rC6QXpXU=;
	b=J0CZ+acV+Ukn98G5LMWXQePXJj/2WFNGTUG/9cEfbur2MK5Rr+bTKZDruTRVYaeuoi0+
	 +ot751exgjDyZGfF5BiypifPbH6gZegPgyJ03MdH0vRPm0J39++++tyRRnMq0YSKSyD+/
	 ANj1kaxUsWoOMG2Gl+rf8AVaRH0SHwBDL3e3gkl7EoSNaDuOLsUAFzB0GvwFSeg6ZxJK2
	 57ylaOMmDwO2Rmj2OGFCTrJiWYcvDFdJQIVEBMvlAfywtOvwn+Ng2XnTQhcU5VNl1Azrj
	 H+ysZN5XRiB0FhK1YU/pD/pPpyB1PAQXci6SLfWmX37I4qk4sOk/wBrxJRUP3c4Vztw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135272;
	bh=YW2DPUEvbhaY04aZNfS0Wi6EQ6Sk83jWhZ/rC6QXpXU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Piek1YXkQqSqBTvXayy5LwOxAqGSVcwFghrDO5RwdqM25NwtJIdCGKXsTBOr4avw0
	 W+ABnunJvJOfQM/V2lXG6TILx5vA8oQValioQiXgnlassyRBapjHgKteAmkjLAyuyq
	 aDwps+As29FJQogP7rZDzPrO/LQMzGanVGwG5lti0UeXZh2zECHwr0mQbCv/DybEMc
	 8dfnQe14x4vqp0PZrcuB5GN2D0vSzC/roGfOYl4GFxcU+JnQ4zY3L+xDz2sFbyvJbD
	 5W0UCKjnvrYw7O7hcMNUL36QX8+7YKYCoV3OdH52KE2IY2ow3/NcNsesw7dkoYFSVG
	 etZLXkZpxospw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CE4E60876;
	Thu, 24 Dec 2026 18:01:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1ADBB2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0B42F80E25
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cHji6t7xHM5n for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BC72A809B7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ctFFi35C
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC72A809B7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:09 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7jxRekaFTWRgn7jxBSPr; Thu, 24 Dec 2026 19:01:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135267; bh=3+3r8uhlyvHfexwEWSQLZRFL1Gf5m04FdK8cQzSI+4A=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=ctFFi35CkxG6s2rbRYckb158VVlOUiylQqBlkCdXuk7Fn2fQK0SbvxJfc9Cy4W3ki
 jLWUtdpNliatzqxMH0yshmQFuBHf5WFheyxbazcbYFJ3dDRj251jHOxR/0iP64k0tC
 20WXiYBq+Goitd08zLr40s80F4YW2hGzlmRRkbyTBzeFaNzKRFYrgmgHln7E9skV+L
 XWLwTylcb+K8l8RnZQlfSk7m5VJtL8gJBRwyk5sU50ufryENtlE/jyKnSXeWtYGZN7
 eEk/n9yJSSZvnE4pLhJfm0A6QN+CEit+lkIGYkmsD4jwTHOutg8jasmUpRFTGZYbQr
 Xqyt9j9smF/RA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Julien Boibessot <julien.boibessot@armadeus.com>
Date: Thu, 24 Dec 2026 19:01:07 +0100
Message-ID: <179813526765.2708924.6246652993140144365.br-v2-7@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOuNVx1RvhYr4mu1qFbrsNJlNFStW6mmwpSBKk0yW6ey7R2avXoeNTBIIACPsM5Zu6DQIP+2W73B2Qh5B9lLVOA+WAV/AC2M1WYXAhrZKUXRcR4lsGTm
 YRC3qklZzXt+lhU8vQqekkT0zmJC8/GFSZHxavQtHmhhOW9QzwUNLcpNttVISIGkrosFuuNaZ50RK+PK2MrZH5gDaa0QRGsdWTDkMGj5lQGELL3+tbZnePCO
 tfZrJ9Te6mqtd7otvsHrlcEV6DjEQ3QXb/EH/F9cWqsWasUsKyfoITLMmctArXQWOxX1KukSo1QsGTLJ3FDIwTa+rMW3N8FTuM7XQmHFpuE=
Subject: [Buildroot] [PATCH v2] package/libcddb: fix build with integer
 iconv_t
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Older uClibc-ng versions define iconv_t as long. GCC 14 rejects
assigning a void pointer to it. Use 0 for an unused descriptor,
which also works when iconv_t is a pointer.

Fixes: https://autobuild.buildroot.org/results/7afa536aadc194ceab841b04bf7f3faff619b901
Fixes: 7c9322810606 ("libcddb: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Submit the patch to libcddb and link SourceForge ticket #10.

https://patchwork.buildroot.org/project/buildroot/patch/a6f89d736d5cc23efa43c50536502472fe95bb73.1798102464.git.giulio.benetti@benettiengineering.com/

 .../0002-lib-handle-integer-iconv_t.patch     | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 package/libcddb/0002-lib-handle-integer-iconv_t.patch

diff --git a/package/libcddb/0002-lib-handle-integer-iconv_t.patch b/package/libcddb/0002-lib-handle-integer-iconv_t.patch
new file mode 100644
index 0000000000..167300a9bc
--- /dev/null
+++ b/package/libcddb/0002-lib-handle-integer-iconv_t.patch
@@ -0,0 +1,46 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] lib: allow iconv_t to be an integer
+
+Some versions of uClibc-ng define iconv_t as long. Assigning NULL
+to an iconv_t then converts a void pointer to an integer, which GCC
+14 rejects.
+
+Use the integer constant 0 for an unused descriptor. This is also a
+null pointer constant when iconv_t is a pointer.
+
+Upstream: https://sourceforge.net/p/libcddb/patches/10/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/lib/cddb_conn.c b/lib/cddb_conn.c
+--- a/lib/cddb_conn.c
++++ b/lib/cddb_conn.c
+@@ -115,8 +115,8 @@
+         c->sites_data = list_new((elem_destroy_cb*)cddb_site_destroy);
+ 
+         c->charset = malloc(sizeof(struct cddb_iconv_s));
+-        c->charset->cd_to_freedb = NULL;
+-        c->charset->cd_from_freedb = NULL;
++        c->charset->cd_to_freedb = 0;
++        c->charset->cd_from_freedb = 0;
+ 
+         c->srch.fields = SEARCH_ARTIST | SEARCH_TITLE;
+         c->srch.cats = SEARCH_ALL;
+@@ -175,15 +175,15 @@
+     cddb_close_iconv(c);
+     c->charset->cd_to_freedb = iconv_open(SERVER_CHARSET, charset);
+     if (c->charset->cd_to_freedb == (iconv_t)-1) {
+-        c->charset->cd_to_freedb = NULL;
++        c->charset->cd_to_freedb = 0;
+         cddb_errno_set(c, CDDB_ERR_INVALID_CHARSET);
+         return FALSE;
+     }
+     c->charset->cd_from_freedb = iconv_open(charset, SERVER_CHARSET);
+     if (c->charset->cd_from_freedb == (iconv_t)-1) {
+         iconv_close(c->charset->cd_to_freedb);
+-        c->charset->cd_to_freedb = NULL;
+-        c->charset->cd_from_freedb = NULL;
++        c->charset->cd_to_freedb = 0;
++        c->charset->cd_from_freedb = 0;
+         cddb_errno_set(c, CDDB_ERR_INVALID_CHARSET);
+         return FALSE;
+     }
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
