Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1988D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lDb6nBTl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E62D081FBD;
	Thu, 10 Dec 2026 11:40:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0pXWQ6jYPp3i; Thu, 10 Dec 2026 11:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0712A81E98
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902800;
	b=AQskhTHSPu7KwFiKSuwdGdBPeT0o24Xsz1+qDgQZGmVD40PW7ff56snylgVYj0LxKcos
	 83wH0pnMBjchsm1D0xfprIl+1mH6qioy9/kD9RXQo9gTp+cBeGkNdP7YmKXslDrmR3tZx
	 2UGJwKIAPAil7kCAen7JmqPh+kqD9BjoseQVYGImnsDU1JD/Wub/GMbOHQd396FSiUB88
	 Iw2qsdSgMeYn9JX58LBg/TROcnByKMJMfREgoZ/9YikdHpwZ33DGaaZ7DnCoRiOvuFFA8
	 xtq50blDBe8JKoQmgXFaQp1hLLrd4P+GjVjsVIyCCriKVAPyyrlPhPDaoci+VJ0Kh+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=udHGJbVEzMih2zqqOWTiHlTUGxAah2ju2izNCUfqOS4=;
	b=fbvZ6ZamscWMAOc26mINNMrnwIGCKpgNID0+xwMFl1rTWOXbXBmB+95GQjPXmcfr/bE+
	 qV/K4OJDrmteaoiOg7svV21CtcojXI5EcOzxEBPlUtGEgxeBgSrBOxWF8YmngTh4RyO8f
	 1mTP0xqKNCd1fapZJCQKTntdrFp8jcCUa82XFIrzpLjp3vHkXQeZMqf5pnWDtfqBEe9Eh
	 PSVMOX0G2A4Dj80mrdoqjffkD22RsL7AeWakT78ijAMB9UoEy7/lvLdjGbicMWqiUCzi3
	 5wDeg5CUd1bSJOdxyybBftZ9vI8NDlLjbWmf2erjbEzSz7v9wyrw2dw0vd8tsjxXCGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796902800;
	bh=udHGJbVEzMih2zqqOWTiHlTUGxAah2ju2izNCUfqOS4=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=lDb6nBTlF+hjqrLBIasZWNykaN4OGADNmGO/FiG33i9ucLpti+eeB0J+uMeONkLzE
	 zdcRn4fwuo246TNaa75x+6uNUQ82vzV13dnuuy9DHNOyMsAZT55Z4kKgQw3CbQOMOa
	 0i10FDIwPpBcUNqJP+jVf3sidFbM7DSnZmR3xCKe/OLZHDAvbInLXOW4MtXTrnnY0L
	 eMVjvvZL8uAND/+1AicWaNy8T+IvegxjUlf1xaLi11PLfgtlzy+FKwlvk1+68HjQV+
	 PGMB5vIrpCqK+bSfBKhMzkpuTn0KOl1JSY0l7FRVI4erSpwMvACwshQpR5iSE+0I2r
	 19dQzAM6N5e7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0712A81E98;
	Thu, 10 Dec 2026 11:40:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 71C8947A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:39:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6CAC2405D0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:39:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6P3zXDGtNzEc for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:39:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8614340071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8614340071
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:39:54 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796902793; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:CG7rwH5PfZiB0Deg1nfvPGDXdUrs
 dgwrCTmVkTwEOo2qoeJ4U7HvKgizMnqYvdYUfR+kM//t6qgCCxSQCRjswmuYDg2jrHSWEEbooqG
 a9smUhPnpWZQyguBSgUUP83PzDlOdTXR10zXG7zlGOhWH9o/zZfwFd+jgYPadSK5ufLfh5pLT9a
 9gvm/YkHX+tOEC8UHhjrptYZKTexXOPoVSmVPpTstgBKsV29TLhA5BMT8a8HeUtbgMR+73jYwLO
 y954zwEZxFpjsUbHMfDBMBqSflgM0aXpXZNIrT2OFSaDKv+0yBc5DbMm4rGf6/WvlFaKG8HEaJ/
 mKuKZ91YE7hTVg==;
Message-Instance: m=1; h=sha256: 4oGMs4WJR3gGIk7LsYlKAVDEWEF3bv30i3qhYcaLDTU=:
 2W1kaOoVCnZchln+n6ci6/Zd/CbBxinEuNElGy+oHs0=, sha512:
 boTPP9JmRgqd59Y7qj//HYc5sYIWcB142qi3ryoysSCwgoxL7bRC2X/PtVtHOJI5bQV99ObsOOSX1F9uagLipg==:
 McOcyQjidpwW9PZkmXuVfc/Ip5kZf2bmnw/AfQ9lu3vzFUD1sQnhaXBNPXW6SqwenoK6+NGTlfnJul4EIuZzKA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Msq2E-1yQ8ga34O0-010yAd; Thu, 10
 Dec 2026 12:39:52 +0100
To: buildroot@buildroot.org
Cc: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Thu, 10 Dec 2026 12:39:40 +0100
Message-ID: <20261210113940.112571-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:XuDZC/oTX1ZSOIggW9JDr12KoKZRH/zPyoxM3xVDgw/vxsBdIMH
 QRZa29P/q5lCpX5rh3LONuwA83dmQP6iyi+iDGGsTYR1pZgTRM+IW5WZ1P57dODPlVRrvlp
 jnCky6L35pFK9X3szt6CbATqYHXB7N1JTWMcxHuWLvu6L8aLlbxCG5aVGxxT4tJP4epheuf
 iOYoZcdT+wFM7k86j5yUA==
UI-OutboundReport: notjunk:1;M01:P0:Rmm2xGJ3s1o=;kQ/QqwX0g2mwVcJPEcuenswMKfP
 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
 p6s0AaM0CD6NGNP
Subject: [Buildroot] [PATCH 1/1] package/sudo: explicitly set rundir
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

If rundir is not set, sudo probes various host directories at
configure time [1], making configuration depend on the build host. If
none of the probed directories exist (e.g. due to sandboxing) rundir
is set to "no", and the build fails because logsrvd is enabled (by
default), but _PATH_SUDO_LOGSRVD_PID is only defined if rundir is not
"no":

./logsrvd_conf.c: In function 'logsrvd_conf_alloc':
./logsrvd_conf.c:1624:38: error: '_PATH_SUDO_LOGSRVD_PID' undeclared (first use in this function)
 1624 |     config->server.pid_file = strdup(_PATH_SUDO_LOGSRVD_PID);
      |                                      ^~~~~~~~~~~~~~~~~~~~~~
./logsrvd_conf.c:1624:38: note: each undeclared identifier is reported only once for each function it appears in

Explicitly set rundir to the default if /var/run were found, which is
the default run dir in Buildroot. The autodetection has existed since
--with-rundir was introduced in [2] (v1.8.10), the potential issue
with _PATH_SUDO_LOGSRVD_PID since it was introduced in [3] (v1.9.0).

[1] https://github.com/sudo-project/sudo/blob/v1.9.17p2/m4/sudo.m4#L132
[2] https://github.com/sudo-project/sudo/commit/aeb5ceead815559ccfd4106646e8f5c9718b2f16
[3] https://github.com/sudo-project/sudo/commit/f908ddd1bf4dc343826b1dc04fdddc02e5f06538

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
This is very similar to c09bec68f14f39e99b40eda89e538a6f4075fe98
("package/openssh: explicitly configure PID file directory"), except
that it leads to build failure instead of unexpected runtime behavior.

 package/sudo/sudo.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/sudo/sudo.mk b/package/sudo/sudo.mk
index e28f7815f9..eaa0dfd806 100644
--- a/package/sudo/sudo.mk
+++ b/package/sudo/sudo.mk
@@ -22,6 +22,7 @@ SUDO_INSTALL_TARGET_OPTS = INSTALL_OWNER="" DESTDIR="$(TARGET_DIR)" install
 SUDO_CONF_OPTS = \
 	--with-tzdir=$(if $(BR2_PACKAGE_TZDATA),/usr/share/zoneinfo,no) \
 	--enable-tmpfiles.d=$(if $(BR2_PACKAGE_SYSTEMD),/usr/lib/tmpfiles.d,no) \
+	--with-rundir=/var/run/sudo \
 	--without-lecture \
 	--without-sendmail \
 	--without-umask \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
