Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D481D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kqmfQDuO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dPsVDqUo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BF5540D65;
	Thu, 24 Dec 2026 08:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mgQiY6oFZJxG; Thu, 24 Dec 2026 08:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6D4B240D6E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102496;
	b=dj5kaP+d+QceaHkjFnN8BWkq3UID78uikTzmSBLFxBnIpBXRsEkGkiIZ76aGTa1smBP7
	 i2SU9LerouZN1MKKYVfGRp/d3Go42c0YSi4GmZElg66X3JnRb+pyUxEUsrMW8sreAqxXh
	 QG3Nj/bRaVx8CB98S/8EEXSTpqBVtW7S4rvwXXlEpt/9QGZrNUVE+4xwQuN1uX5MPRiz7
	 VxsgXt5ROIC/KnWXzYSXJddcDrUkBYiYnc9FGmc9JKX7L0HXvSW2V4hkahlIctJaCU8IW
	 98fh29cRCEEOjlKa3YGSD6konjee/u/ID7z400eHMhtWfa6DEcgjlk43jsqGAdNKu3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bw+EVqYXXbvJHUyJRUBtFX3arXufsV9gHnyt1b9BXH4=;
	b=D+dCbmCFSEz1iCQl9snOHN+iNAPgV7zwwHcWa19nIAsZvFC863Ly2SZnSf0FvekDzd5V
	 Q37h2XRpKm4baz//8ANywKCCXrtykSGwUEnxAXtNtalnf+DGmXVRbKDzVikg40VnyFqZh
	 u4wV72hU6107L+CLGf9A8TYcnDE+jF2I2qmt56IFgSoIXs5xu5HGbOZFtECkk3tb8V9Aj
	 RqbCy0ycHg6p3Lq+z/BsG58kQQqvsBJgCUkPZ0ZPF5tSffqOzyhh4Ww8FnSXLTGIn5s6n
	 UN7WRqCzgWySvJqrMQbypRrr8bi+LvPvIjehFywBi814eABjRc/FMIEwgpEHQY3qkrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dPsVDqUo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102496;
	bh=bw+EVqYXXbvJHUyJRUBtFX3arXufsV9gHnyt1b9BXH4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kqmfQDuOlM9pfy0mEnHZzxcahQvQB+nO1lnzkOWoUyIDpVGPSXDL09DEHDo0GorOV
	 9qm29RqHOjxgEbe/vl1+oXkaS95bBVi1k6RE63Cteaiq3EOzU7O3h2k5rtuX8vuB0h
	 ErabmkcP+C1eOXZaKBU4DnbRPsPw/jEvmAaPILlBt7LI9CPjKFDNcSxpc+x4bg7d3T
	 W4/w0fwAfYPGQwXkVaiRBcmoxmbWUixq1Ub6foa2vWzGC+nuAmm8m8zWwdbSEt4Agp
	 QJuOTcn3whzwd4EBVbvaQaFhyTNXrtyax705FBDszf4QkpODRk4Pbanhw3tv+pb2bo
	 5dVnTFutjJWgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D4B240D6E;
	Thu, 24 Dec 2026 08:54:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C01F1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 080F940B1C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R848hhyLfmTZ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3D5EF40B2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dPsVDqUo
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3D5EF40B2D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id geawxK39piOfWgeaxx7N9y; Thu, 24 Dec 2026 09:54:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102483; bh=kDptfICswRom/ugouFqHPh3BaCsyA07mtNyiwWRpAC0=;
 h=From:To:Subject:Date:MIME-Version;
 b=dPsVDqUo00PQ4dE5w896IA1MXZE3Tee5rnkSs3W2oq6uvAWmEOWaJWN5Nh5eVsdYY
 Jz4T1JgtYZFvsEiXvc5S5alI2c3xBXmcpG+89JvJXxd+S++X+elUJIZq5Y2kcXpmOo
 GuVA91W+EknVIBEFFeGyNuaEN0votKO5/gYpo2/1KDW6H7llakN7WqgyhzukQ87hnq
 V5V55PJLo4jgvBchmWrqtzP/XxmtsiNDVeMjO3wSdKEatM6wSI3tOYk3JYiV4obmUQ
 YP2Er0ekRj+PVyV/u5cSL5OEphI1C36TNnzyVL3ikKDnzHaADnEkYcDElUiKlsXy3P
 HxLzsWhryWJ1Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Julien Boibessot <julien.boibessot@armadeus.com>
Date: Thu, 24 Dec 2026 09:54:38 +0100
Message-ID: <a6f89d736d5cc23efa43c50536502472fe95bb73.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGMMYJ4R6t11uC/sCzU52Y6HbT1oPR6saZSO/MXneU0FQviwfp0E/IaTfkh0fAfYfuWvDSU6JVdTF5piC9u2JKdabjw9PIp9z5xZcT9agw6GQ/mtHrTF
 R5hLOwLolEDF8EIXmyfJESXJrBy1r5nPqTDZKwRFcvWqxTEW9NWgms8EEwRNjjfETCyCjjeZE7fqaq6i+MhYNCMn0fWJTSXOQeSdArUcsCJb1kdtzikiUAc/
 kVCMHANKzaijUqRT1Ct7K9WgC51TYdy3Q0mV5HHJ3tw=
Subject: [Buildroot] [PATCH 03/10] package/libcddb: fix build with integer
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Older uClibc-ng versions define iconv_t as long. Assigning NULL to the
conversion descriptors in cddb_conn.c then triggers an integer
conversion error with GCC 14.

Use 0 instead, which also works for pointer-valued iconv_t.

Fixes:
https://autobuild.buildroot.org/results/7afa536aadc194ceab841b04bf7f3faff619b901

Fixes: 7c9322810606 ("libcddb: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0002-lib-handle-integer-iconv_t.patch     | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 package/libcddb/0002-lib-handle-integer-iconv_t.patch

diff --git a/package/libcddb/0002-lib-handle-integer-iconv_t.patch b/package/libcddb/0002-lib-handle-integer-iconv_t.patch
new file mode 100644
index 0000000000..eb7e1d097b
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
+Upstream: Not submitted yet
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
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
