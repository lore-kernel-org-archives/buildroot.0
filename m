Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974F1606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 08:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JtP6i8kv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=Md3QHIt6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EA9940497;
	Mon, 30 Nov 2026 08:06:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eEeTphmIuxxe; Mon, 30 Nov 2026 08:06:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B50C2404C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796025976;
	b=SVcb+J1L3Ek6XT6X8qy5dLpkYu19RNXo7638+yk+nBigzcMSjXD/hyvU6MjCrZqQNYV1
	 JBZQ7RpTIp7IjRSSaDhq2Vk5Hk+ltHnGwUyWZ1LRrsyp5jf5apZbkh8CPyh4ANezy1aSD
	 qigCVqfRnIwKtWF5uCn3121AjkRhPjzd/qCM8NMsQH/ge8wSMBEYWUiDx0d7+cmJSlp4P
	 fA/0CijWgDJb/BgbW+nGJ2puz32J83LwLC9f6eVT5PV8AR1Xk8QhBYStUhrJtx+AnP0F9
	 dTC64AlIVBDFoOdUliGqo58+iopGfhoY8Vbj1tx/YgzLG8yC4nbMHnL6Q4u4L6Iz8dA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796025976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:From:To:CC:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZHJ+GGwsazM+UAHlPgywNE1FKn4NbrlpjiQabSMNzEo=;
	b=Y4ysF0lW2oEvAauo6td3cBYKFsTei3Ce5p8ekzrsQSzogE5rq0ftisa1fZOoOmwgrjVB
	 HsfsLOFEF5bcFU0IDoSADNDvSHUgR8ELLFJhLJ850ONDODQi+GJJBJdKZ25jfrmQUuaaz
	 UmpV5TeGSE4HEZxjMm+P7T2t2w8JHlC2/vReVTZKHI7VJQ9NUXICi8tphc5K09Fkk6ZPS
	 yRXUFxp8X79uPOc6WdYnKyJDmtgT5kw3WhrOwGSiZtwV7LxfgsNuv13X2GBy+9ELemhfA
	 U88/M3QfHAy6jIRE0wVyLg7aTnlC+7WZV7K1CHVyj+lmfSGgqdDc6HNBCL6NzpdQpBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796025976;
	bh=ZHJ+GGwsazM+UAHlPgywNE1FKn4NbrlpjiQabSMNzEo=;
	h=From:To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JtP6i8kvu7evpB18Ia0Ze8kdHqiqgNz4j3CqaUgud83xFxHvQ/25tLq8FQToax9WF
	 gERyynBYWt/kKaAUWIG+ZTlXrFyI8rMLI0zF9R1wygObo1biAyMyREMaxJ4w6TWUNS
	 8RTjXVEtxfMxRHtcZDoOOSMfQm90W8bYmrICk6tpweEXF+doRgrwJTiqXhn3jiITKJ
	 5jXFzbClcdBZo8bocxCnNCePK34ablY9NMawwNLlAhaWoacBOK17LuF66CSbzWKBL1
	 m0VlCN4iM3y9M6WVo5fmwSh9OHLBRIsuRKY+OIrVAelJL5bQmuRNWgUe0hl8DlRVj3
	 eDSDiWeDe7XkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B50C2404C0;
	Mon, 30 Nov 2026 08:06:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CCF29C7
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:06:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A05660661
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:06:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FyS1l_sx0Leu for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 08:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD48E605F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.12.126.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.126.236;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=Md3QHIt6
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.126.236])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CD48E605F5
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1796025973; x=1827561973;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=yi9Ai1nvDwldv7J/HLQ5qopdEiY0OD1NYXa/+uH+FLE=;
 b=Md3QHIt6jLsuHrbNi7nQncpykjK2tZaH1iRtqhOsJDi+N2Xq1X9/8ZM9
 ihD4lFU/3bH/PKuQfUIU74yLHoHuCmWL8hPxTCkzcvh2/qF/orUEcJJv9
 mN3V+NqLIq0mQTHzQooPWiyW7ULaxbrcFY4n+S6wo2kgcYPih0WMhbmIF
 DkUfjQpRluu8sv3QWg3k7UuwMQ01rJhpLqRywdAHnPxjKyQHXy8X+XMur
 js6hwfJTE0o8j8U+vAi+SPBIzyDkWDsnl3MkhQ/+Fl4aibPmJbB+TLKZ8
 W8dHiG6ZrcJwfMsbg/pIb8W4Bvy2mpULOBnO/SgAXRPILf2u2Y/xAwnBY Q==;
X-CSE-ConnectionGUID: PxhJu7M6Sp2wjr65HOGx3w==
X-CSE-MsgGUID: qzuov2GdTVyrWgke9V1sDA==
Received: from unknown (HELO opfedv1rlp0c.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 30 Nov 2026 09:06:09 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0c.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:06:09 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56;
 Mon, 30 Nov 2026 09:06:07 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Mon, 30 Nov 2026 09:06:07 +0100
X-CSE-ConnectionGUID: GreZuiH/TB+ksJwD0k8GWw==
X-CSE-MsgGUID: swq36iapQ7azYsU+mU2DyQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; d="scan'208";a="509026372"
X-Amp-Result: SKIPPED(no attachment in message)
From: <yann.morin@orange.com>
To: <buildroot@buildroot.org>
CC: <yann.morin@orange.com>, Bernd Kuhls <bernd@kuhls.net>
Date: Mon, 30 Nov 2026 09:06:07 +0100
Message-ID: <5979f6b63b925b9d9b112ded4bb830181a7087e6.1796025967.git.yann.morin@orange.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: OPE16NORMBX605.corporate.adroot.infra.ftgroup
 (10.115.27.29) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
Subject: [Buildroot] [PATCH] pacakge/gpsd: bump version to 3.28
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin@orange.com>

Drop backported patches; backport two new fixes.

Changelog: https://gitlab.com/gpsd/gpsd/-/blob/release-3.28/NEWS

Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
Cc: Bernd Kuhls <bernd@kuhls.net>
---
 ...f.py.in-Quote-double-quotes-in-title.patch |  50 -----
 ...den-gpsd_packetdump-and-gps_visibili.patch |  78 ++++++++
 ...-Use-CLOCK_MONOTONIC-if-availble-for.patch | 188 ++++++++++++++++++
 ...prof.py.in-Quote-back-ticks-in-title.patch |  48 -----
 ...prof.py.in-Quote-back-ticks-in-title.patch |  60 ------
 package/gpsd/gpsd.hash                        |   2 +-
 package/gpsd/gpsd.mk                          |   7 +-
 7 files changed, 268 insertions(+), 165 deletions(-)
 delete mode 100644 package/gpsd/0001-clients-gpsprof.py.in-Quote-double-quotes-in-title.patch
 create mode 100644 package/gpsd/0001-libgps-hex.c-Harden-gpsd_packetdump-and-gps_visibili.patch
 create mode 100644 package/gpsd/0002-clients-gpsctl.c-Use-CLOCK_MONOTONIC-if-availble-for.patch
 delete mode 100644 package/gpsd/0002-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
 delete mode 100644 package/gpsd/0003-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch

diff --git a/package/gpsd/0001-clients-gpsprof.py.in-Quote-double-quotes-in-title.patch b/package/gpsd/0001-clients-gpsprof.py.in-Quote-double-quotes-in-title.patch
deleted file mode 100644
index 8be7040fa5..0000000000
--- a/package/gpsd/0001-clients-gpsprof.py.in-Quote-double-quotes-in-title.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 5581ba196d826a984fbfaf792b7d58535f9911ce Mon Sep 17 00:00:00 2001
-Message-ID: <5581ba196d826a984fbfaf792b7d58535f9911ce.1791178679.git.yann.morin@orange.com>
-From: "Gary E. Miller" <gem@rellim.com>
-Date: Wed, 1 Jul 2026 17:55:57 -0700
-Subject: [PATCH] clients/gpsprof.py.in: Quote double quotes in title.
-
-Someone could use the double quote to break out of the
-string and add gnuplot commnds.
-
-For issue 404.
-Reported by: CuB3y0nd, and Wade Sparks <wsparks@vulncheck.com>
-Upstream: https://gitlab.com/gpsd/gpsd/-/commit/5581ba196d826a984fbfaf792b7d58535f9911ce
-CVE: CVE-2026-58459
-Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
-
----
- clients/gpsprof.py.in | 8 ++++++--
- 1 file changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/clients/gpsprof.py.in b/clients/gpsprof.py.in
-index 5c18f50ff..261e72665 100644
---- a/clients/gpsprof.py.in
-+++ b/clients/gpsprof.py.in
-@@ -198,6 +198,10 @@ class plotter(object):
-         if 'subtype' in self.device:
-             desc += "\\n%s" % self.device['subtype']
- 
-+        # escape ", and \n, for gnuplot, to not break strings
-+        desc = desc.replace('"', '\\042')
-+        desc = desc.replace('\n', '')
-+
-         return desc
- 
-     def collect(self, verb, log_fp=None):
-@@ -1262,10 +1266,10 @@ if __name__ == '__main__':
-         # Ship the plot to standard output
-         if not options.title:
-             options.title = plot.whatami()
--            # escape " for gnuplot
--            options.title = options.title.replace('"', '\\"')
-         if options.subtitle:
-             options.title += '\\n' + options.subtitle
-+        # escape " for gnuplot, to not break strings
-+        options.title = options.title.replace('"', '\\042')
-         term_opts = ""
-         truecolor_terms = ['png', 'sixelgd', 'wxt']
-         if options.terminal in truecolor_terms:
--- 
-2.43.0
-
diff --git a/package/gpsd/0001-libgps-hex.c-Harden-gpsd_packetdump-and-gps_visibili.patch b/package/gpsd/0001-libgps-hex.c-Harden-gpsd_packetdump-and-gps_visibili.patch
new file mode 100644
index 0000000000..8179eabd15
--- /dev/null
+++ b/package/gpsd/0001-libgps-hex.c-Harden-gpsd_packetdump-and-gps_visibili.patch
@@ -0,0 +1,78 @@
+From 648cce26118a5200fea6169d3c9aeee4709928ee Mon Sep 17 00:00:00 2001
+Message-ID: <648cce26118a5200fea6169d3c9aeee4709928ee.1796024559.git.yann.morin@orange.com>
+From: "Gary E. Miller" <gem@rellim.com>
+Date: Tue, 24 Nov 2026 19:51:20 -0800
+Subject: [PATCH] libgps/hex.c: Harden gpsd_packetdump() and gps_visibilize()
+
+Check for zero output buffer. gpsd_packetdump() converts \r, \n, \t
+instead of passing unchanged.
+
+Upstream: https://gitlab.com/gpsd/gpsd/-/commit/648cce26118a5200fea6169d3c9aeee4709928ee
+Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
+
+---
+ include/gps.h |  4 ++--
+ libgps/hex.c  | 18 +++++++++++-------
+ 2 files changed, 13 insertions(+), 9 deletions(-)
+
+diff --git a/include/gps.h b/include/gps.h
+index 6e57ebaeb..a6c4162fe 100644
+--- a/include/gps.h
++++ b/include/gps.h
+@@ -3049,8 +3049,8 @@ extern int gps_mainloop(struct gps_data_t *, int,
+                         void (*)(struct gps_data_t *));
+ extern const char *gps_data(const struct gps_data_t *);
+ extern const char *gps_errstr(const int);
+-extern char *gps_visibilize(char *outbuf, size_t outlen,
+-                            const char *inbuf, size_t inlen);
++extern const  char *gps_visibilize(char *outbuf, size_t outlen,
++                                   const char *inbuf, size_t inlen);
+ 
+ int json_toff_read(const char *buf, struct gps_data_t *,
+                   const char **);
+diff --git a/libgps/hex.c b/libgps/hex.c
+index 1f744a9bd..fc9bfbf21 100644
+--- a/libgps/hex.c
++++ b/libgps/hex.c
+@@ -30,13 +30,13 @@ const char *gpsd_packetdump(char *scbuf, size_t scbuflen,
+ {
+     const unsigned char *cp;
+ 
+-    if (NULL == binbuf) {
++    if (NULL == binbuf ||
++        0 == binbuflen ||
++        0 == scbuflen) {
+         return "";
+     }
+     for (cp = binbuf; cp < binbuf + binbuflen; cp++) {
+-        if (0x7f <= *cp ||
+-            (!ISPRINT(*cp) &&
+-             !ISSPACE(*cp))) {
++        if (!ISPRINT(*cp)) {
+             // some non-printable, do it the hard way.
+             return gps_hexdump(scbuf, scbuflen, binbuf, binbuflen);
+         }
+@@ -311,13 +311,17 @@ ssize_t hex_escapes(char *cooked, const char *raw)
+ 
+ // copy inbuf string to outbuf, replacingg non-printing characters
+ // slow, but only used for debug output
+-char *gps_visibilize(char *outbuf, size_t outlen,
+-                     const char *inbuf, size_t inlen)
++const char *gps_visibilize(char *outbuf, size_t outlen,
++                          const char *inbuf, size_t inlen)
+ {
+     const char *sp;
+     size_t next = 0;
+ 
+-    outbuf[0] = '\0';
++    if (NULL == outbuf ||
++        0 == outlen ||
++        0 == inlen) {
++        return "";
++    }
+     // FIXME!! snprintf() when strlcat() will do!
+     for (sp = inbuf; sp < inbuf + inlen && (next + 6) < outlen; sp++) {
+         int ret;
+-- 
+2.43.0
+
diff --git a/package/gpsd/0002-clients-gpsctl.c-Use-CLOCK_MONOTONIC-if-availble-for.patch b/package/gpsd/0002-clients-gpsctl.c-Use-CLOCK_MONOTONIC-if-availble-for.patch
new file mode 100644
index 0000000000..daaff04078
--- /dev/null
+++ b/package/gpsd/0002-clients-gpsctl.c-Use-CLOCK_MONOTONIC-if-availble-for.patch
@@ -0,0 +1,188 @@
+From 879b5522abf4a5cf09befe9211b9cbcef62bb913 Mon Sep 17 00:00:00 2001
+Message-ID: <879b5522abf4a5cf09befe9211b9cbcef62bb913.1796024673.git.yann.morin@orange.com>
+From: "Yann E. MORIN" <yann.morin@orange.com>
+Date: Sat, 28 Nov 2026 17:22:43 -0800
+Subject: [PATCH] clients/gpsctl.c:  Use CLOCK_MONOTONIC, if availble for
+ timeout.
+
+If CLOCK_MONOTONIC is available, allow one 5 second or greater step
+before calling timeout.
+
+Some edits from:  Sanjeev Gupta <ghane0@gmail.com>
+
+See Merge Request 493.
+
+Upstream: https://gitlab.com/gpsd/gpsd/-/commit/879b5522abf4a5cf09befe9211b9cbcef62bb913
+Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
+
+---
+ clients/gpsctl.c    | 98 ++++++++++++++++++++++++++++++++++++++++-----
+ include/os_compat.h |  1 +
+ libgps/os_compat.c  |  3 ++
+ 3 files changed, 91 insertions(+), 11 deletions(-)
+
+diff --git a/clients/gpsctl.c b/clients/gpsctl.c
+index 78eb9e981..b47c7556f 100644
+--- a/clients/gpsctl.c
++++ b/clients/gpsctl.c
+@@ -72,6 +72,44 @@ static void settle(struct gps_device_t *session)
+  */
+ #define NON_ERROR 0  // must be distinct from any gps_mask_t value
+ 
++
++/*
++ * Sample the clock used to bound gps_query().
++ *
++ * CLOCK_MONOTONIC does not follow wall-clock steps.  The return is
++ * checked: on failure the timespec is not written.  EINVAL means
++ * CLOCK_MONOTONIC is unsupported, and CLOCK_REALTIME is used instead.
++ * That fallback, and some virtual machines' CLOCK_MONOTONIC, can jump.
++ *
++ * Returns true on success.
++ */
++static bool query_clock(struct timespec *ts)
++{
++    static bool warned = false;
++
++    if (0 == clock_gettime(CLOCK_MONOTONIC, ts)) {
++        return true;
++    }
++    if (EINVAL != errno) {
++        GPSD_LOG(LOG_ERROR, &context.errout,
++                 "clock_gettime(CLOCK_MONOTONIC) failed: %s(%d)\n",
++                 strerror(errno), errno);
++        return false;
++    }
++    if (0 == clock_gettime(CLOCK_REALTIME, ts)) {
++        if (!warned) {
++            warned = true;
++            GPSD_LOG(LOG_WARN, &context.errout,
++                     "CLOCK_MONOTONIC unsupported, using CLOCK_REALTIME\n");
++        }
++        return true;
++    }
++    GPSD_LOG(LOG_ERROR, &context.errout,
++             "clock_gettime(CLOCK_REALTIME) failed: %s(%d)\n",
++             strerror(errno), errno);
++    return false;
++}
++
+ // send a query to gpsd and wait on an expected response type
+ static bool gps_query(struct gps_data_t *gpsdata,
+                       gps_mask_t expect,
+@@ -81,9 +119,9 @@ static bool gps_query(struct gps_data_t *gpsdata,
+     static fd_set rfds;
+     char buf[BUFSIZ];
+     va_list ap;
+-    time_t starttime;
+-    struct timespec tv;
++    struct timespec starttime, prevtime;
+     sigset_t oldset, blockset;
++    bool have_stepped = false;
+ 
+     (void)sigemptyset(&blockset);
+     (void)sigaddset(&blockset, SIGHUP);
+@@ -108,14 +146,28 @@ static bool gps_query(struct gps_data_t *gpsdata,
+     GPSD_LOG(LOG_PROG, &context.errout, "gps_query(), wrote, %s\n", buf);
+ 
+     FD_ZERO(&rfds);
+-    starttime = time(NULL);
++    /*
++     * Bound the wait by a monotonic clock.  Wall-clock steps (user
++     * input, ntpd -q, chronyd, swclock, and similar) must not look
++     * like a timeout.  An RTC does not prevent them: it is read once,
++     * at boot.
++     *
++     * A sample-to-sample step larger than 5 seconds, either way,
++     * restarts the window.  That covers a faked CLOCK_MONOTONIC and
++     * the CLOCK_REALTIME fallback used when monotonic is unsupported.
++     */
++    if (!query_clock(&starttime)) {
++        return false;
++    }
++    prevtime = starttime;
++
+     for (;;) {
++        struct timespec tv = {2,0};   // pselect() timeout
++
+         FD_CLR(gpsdata->gps_fd, &rfds);
+ 
+         GPSD_LOG(LOG_PROG, &context.errout, "waiting...\n");
+ 
+-        tv.tv_sec = 2;
+-        tv.tv_nsec = 0;
+         // (socket_t) to pacify codacy.
+         if (-1 == pselect((socket_t)gpsdata->gps_fd + 1, &rfds, NULL, NULL,
+                           &tv, &oldset)) {
+@@ -142,12 +194,36 @@ static bool gps_query(struct gps_data_t *gpsdata,
+             return true;
+         }
+         // else
+-        if (0 < timeout &&
+-            (time(NULL) - starttime > timeout)) {
+-            GPSD_LOG(LOG_ERROR, &context.errout,
+-                     "timed out after %d seconds\n",
+-                     timeout);
+-            return false;
++        if (0 < timeout) {
++            struct timespec curtime;
++            double step, elapsed;
++
++            if (!query_clock(&curtime)) {
++                return false;
++            }
++
++            /* 5 seconds is the Largest change still treated as time spent
++             * waiting. pselect() above waits at most 2 seconds, so a
++             * larger jump either way is a stepped clock, not gpsd failing
++             * to answer. */
++
++            step = TS_SUB_D(&curtime, &prevtime);
++            elapsed = TS_SUB_D(&curtime, &starttime);
++            // allow one step,
++            if (false == have_stepped &&
++                5 < fabs(step)) {
++                GPSD_LOG(LOG_WARN, &context.errout,
++                         "clock stepped by %.1f seconds, restarting timeout\n",
++                         step);
++                starttime = curtime;
++                have_stepped = true;
++            } else if (timeout < fabs(elapsed)) {
++                GPSD_LOG(LOG_ERROR, &context.errout,
++                         "timed out after %.1f seconds\n",
++                         elapsed);
++                return false;
++            }
++            prevtime = curtime;
+         }
+     }
+ 
+diff --git a/include/os_compat.h b/include/os_compat.h
+index dcd9227cc..1478f9cbe 100644
+--- a/include/os_compat.h
++++ b/include/os_compat.h
+@@ -45,6 +45,7 @@ struct timespec {
+ 
+ // OS X does not have clock_gettime
+ #define CLOCK_REALTIME 0
++#define CLOCK_MONOTONIC 1
+ int clock_gettime(clockid_t, struct timespec *);
+ 
+ #endif  // !HAVE_CLOCK_GETTIME
+diff --git a/libgps/os_compat.c b/libgps/os_compat.c
+index dabc5a5fa..02624fb43 100644
+--- a/libgps/os_compat.c
++++ b/libgps/os_compat.c
+@@ -33,6 +33,9 @@ const char *gpsd_version = VERSION;
+  * it turns out that clock_get_time() only has microsecond resolution,
+  * in spite of the data format, and it's also substantially slower than
+  * gettimeofday().  Thus, it makes no sense to do anything special for OSX.
++ *
++ * This compat helper also does not implement CLOCK_MONOTONIC, so is
++ * susceptible to (possibly huge) forward and backward time jumps.
+  */
+ 
+ int clock_gettime(clockid_t clk_id, struct timespec *ts)
+-- 
+2.43.0
+
diff --git a/package/gpsd/0002-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch b/package/gpsd/0002-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
deleted file mode 100644
index 53e1cac1cc..0000000000
--- a/package/gpsd/0002-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 1a6bb7bcbdf58aa940132e630870af061dc88537 Mon Sep 17 00:00:00 2001
-Message-ID: <1a6bb7bcbdf58aa940132e630870af061dc88537.1791178680.git.yann.morin@orange.com>
-From: "Gary E. Miller" <gem@rellim.com>
-Date: Tue, 7 Jul 2026 13:41:54 -0700
-Subject: [PATCH] clients/gpsprof.py.in: Quote back ticks in title.
-
-Someone could use the back tick to break out of the string and add
-gnuplot commnds.
-
-For issue 404.
-Reported by: CuB3y0nd, and Wade Sparks <wsparks@vulncheck.com>
-Upstream: https://gitlab.com/gpsd/gpsd/-/commit/1a6bb7bcbdf58aa940132e630870af061dc88537
-CVE: CVE-2026-58459
-Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
-
----
- clients/gpsprof.py.in | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/clients/gpsprof.py.in b/clients/gpsprof.py.in
-index 261e72665..202214769 100644
---- a/clients/gpsprof.py.in
-+++ b/clients/gpsprof.py.in
-@@ -198,8 +198,9 @@ class plotter(object):
-         if 'subtype' in self.device:
-             desc += "\\n%s" % self.device['subtype']
- 
--        # escape ", and \n, for gnuplot, to not break strings
-+        # escape ", `, and \n, for gnuplot, to not break strings
-         desc = desc.replace('"', '\\042')
-+        desc = desc.replace('`', '\\140')
-         desc = desc.replace('\n', '')
- 
-         return desc
-@@ -1268,8 +1269,9 @@ if __name__ == '__main__':
-             options.title = plot.whatami()
-         if options.subtitle:
-             options.title += '\\n' + options.subtitle
--        # escape " for gnuplot, to not break strings
-+        # escape ",  and`, for gnuplot, to not break strings
-         options.title = options.title.replace('"', '\\042')
-+        options.title = options.title.replace('"', '\\140')
-         term_opts = ""
-         truecolor_terms = ['png', 'sixelgd', 'wxt']
-         if options.terminal in truecolor_terms:
--- 
-2.43.0
-
diff --git a/package/gpsd/0003-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch b/package/gpsd/0003-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
deleted file mode 100644
index f2e875bb02..0000000000
--- a/package/gpsd/0003-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-From 4c06658e988f4ced1a7a574ce082a22ef625df56 Mon Sep 17 00:00:00 2001
-Message-ID: <4c06658e988f4ced1a7a574ce082a22ef625df56.1791178681.git.yann.morin@orange.com>
-From: "Gary E. Miller" <gem@rellim.com>
-Date: Tue, 7 Jul 2026 14:23:56 -0700
-Subject: [PATCH] clients/gpsprof.py.in: Quote back ticks in title.
-
-Second try.  Also quote "terminal".
-
-Someone could use the back tick to break out of the string and add
-gnuplot commnds.
-
-For issue 404.
-Reported by: CuB3y0nd, and Wade Sparks <wsparks@vulncheck.com>
-Upstream: https://gitlab.com/gpsd/gpsd/-/commit/4c06658e988f4ced1a7a574ce082a22ef625df56
-CVE: CVE-2026-58459
-Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
-
----
- clients/gpsprof.py.in | 14 ++++++++++----
- 1 file changed, 10 insertions(+), 4 deletions(-)
-
-diff --git a/clients/gpsprof.py.in b/clients/gpsprof.py.in
-index 202214769..e91367ee3 100644
---- a/clients/gpsprof.py.in
-+++ b/clients/gpsprof.py.in
-@@ -200,7 +200,7 @@ class plotter(object):
- 
-         # escape ", `, and \n, for gnuplot, to not break strings
-         desc = desc.replace('"', '\\042')
--        desc = desc.replace('`', '\\140')
-+        desc = desc.replace("\x60", '\\140')
-         desc = desc.replace('\n', '')
- 
-         return desc
-@@ -1271,13 +1271,19 @@ if __name__ == '__main__':
-             options.title += '\\n' + options.subtitle
-         # escape ",  and`, for gnuplot, to not break strings
-         options.title = options.title.replace('"', '\\042')
--        options.title = options.title.replace('"', '\\140')
-+        options.title = options.title.replace("\x60", '\\140')
-         term_opts = ""
-         truecolor_terms = ['png', 'sixelgd', 'wxt']
-         if options.terminal in truecolor_terms:
-             term_opts = 'truecolor'
--        sys.stdout.write("set terminal %s size 800,950 %s\n"
--                         "set termoption enhanced\n"
-+
-+        # escape ", `, and \n, for gnuplot, to not break strings
-+        options.terminal = options.terminal.replace('"', '\\042')
-+        options.terminal = options.terminal.replace("\x60", '\\140')
-+        options.terminal = options.terminal.replace('\n', '')
-+
-+        sys.stdout.write('set terminal "%s" size 800,950 %s\n'
-+                         'set termoption enhanced\n'
-                          % (options.terminal, term_opts))
-         # double quotes on title so \n is parsed by gnuplot
-         sys.stdout.write('set title noenhanced "%s\\n\\n"\n' % options.title)
--- 
-2.43.0
-
diff --git a/package/gpsd/gpsd.hash b/package/gpsd/gpsd.hash
index 38604c72b8..ad3ddf986c 100644
--- a/package/gpsd/gpsd.hash
+++ b/package/gpsd/gpsd.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  409873f5048462ef1ac413a51ab35caa8b50b31be62b3347bee1cc2994e7c649  gpsd-3.27.5.tar.gz
+sha256  72f7937f36d98fb348e9fa044ad1e72955982ec5938609b18e4ee7c9e04f83f2  gpsd-3.28.tar.gz
 sha256  fdf339997bbca9eaf507476b82fbcac608fc39a3d89b86b51e16db4c9f933716  COPYING
diff --git a/package/gpsd/gpsd.mk b/package/gpsd/gpsd.mk
index b23bc4c065..a2860a1485 100644
--- a/package/gpsd/gpsd.mk
+++ b/package/gpsd/gpsd.mk
@@ -4,17 +4,12 @@
 #
 ################################################################################
 
-GPSD_VERSION = 3.27.5
+GPSD_VERSION = 3.28
 GPSD_SITE = http://download-mirror.savannah.gnu.org/releases/gpsd
 GPSD_LICENSE = BSD-2-Clause
 GPSD_LICENSE_FILES = COPYING
 GPSD_CPE_ID_VALID = YES
 
-# 0001-clients-gpsprof.py.in-Quote-double-quotes-in-title.patch
-# 0002-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
-# 0003-clients-gpsprof.py.in-Quote-back-ticks-in-title.patch
-GPSD_IGNORE_CVES = CVE-2026-58459
-
 GPSD_SELINUX_MODULES = gpsd
 GPSD_INSTALL_STAGING = YES
 
-- 
2.43.0

____________________________________________________________________________________________________________
Ce message et ses pieces jointes peuvent contenir des informations confidentielles ou privilegiees et ne doivent donc
pas etre diffuses, exploites ou copies sans autorisation. Si vous avez recu ce message par erreur, veuillez le signaler
a l'expediteur et le detruire ainsi que les pieces jointes. Les messages electroniques etant susceptibles d'alteration,
Orange decline toute responsabilite si ce message a ete altere, deforme ou falsifie. Merci.

This message and its attachments may contain confidential or privileged information that may be protected by law;
they should not be distributed, used or copied without authorisation.
If you have received this email in error, please notify the sender and delete this message and its attachments.
As emails may be altered, Orange is not liable for messages that have been modified, changed or falsified.
Thank you.

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
