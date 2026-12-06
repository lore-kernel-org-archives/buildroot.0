Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49A6606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FLwBfNlQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aDDfBwwr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B18228102A;
	Sun,  6 Dec 2026 15:11:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uoRmiF57kjJY; Sun,  6 Dec 2026 15:11:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8EDC780F9E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569881;
	b=WJG4OY86w0KK1kGHpqkkHXq41zrt1RC3PzASsGOt/3eQaInCXsmFJ+bWHr9Ob/rN5hwc
	 uSb3mHLcmGj7+VRLPDw2Ka16jKPsXOMHAawCKG+bvwMMBvIgoX3/t+lgieSScd/AtWjYZ
	 PhAuCVdbbfEfQFanQp6svTcmRsaCOEWVZfd/itbnbzHztxBLjk2+lqorxg7pxYFpD4SwK
	 KxiyFxqcTqVSqRX2Y/FwO750CO21F27kTbnF+1ub5XUmC5OlXKANsSoVUkWgwUtt98qwZ
	 MGbwuo/4gAyoXH/aX2qbXdO+eKyb8DhZHB1nkH1jCnDgzB71lBozkIif+Q2xi6wdSHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569881;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=tC/7SkxnVdJ0dvbaLUn1EypgDKoSGQ8M5lQChp3IuCs=;
	b=roS2VYnvmbedPCota2AhF8CiISAH6EKkFeRIkTj+QU/7TxvXG8/uN1TTFPqjGSqwnj+8
	 z7aCUpo8ARP1Nd6syKyZeuOAi8iD6+EtTsbQN9by8DivinG5xB0eIj9l+CJHZYouYYKbp
	 gfXTE9bD/4Jzqf/Ofw9OanUddG5kXhJRnwyw2597N0wpp6pA99zPgxa5YzwsTifKmIshn
	 8aFQbnuy3m8UIJhiWQRjn0UIf9gaDKulWKIgcr7gxPZ+WNbcBfMeHlCqobZ7G3YPGCXSC
	 CMFWjTC7srNjuFgqkUo4hWvvl+UPcz7p+MqQIs2LleMbMh/mYE1SqEAqb3eOGBJoxzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569881;
	bh=tC/7SkxnVdJ0dvbaLUn1EypgDKoSGQ8M5lQChp3IuCs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=FLwBfNlQyUoK6lwMfTtb2zi/HXaBZrdLZ7wChO7WRPhDSzNrSBr7LFaCBOCa73nL7
	 DP68C0wbvhSQmIZ//levbxylnJk7gbYogO4h/rS6WdvJ9aaWMg6zHKnx5d4278VDhH
	 g6OCm9vNE7aq4XWeOql7VEKcro7VDWTsAefru6vmKTLcW+AXO3dxwttenp05SPjxcV
	 fpPSQ/oh5HhRKs1xav3651TdLvhCNhyzSpr4G31EdeujJiGdpGDdFPRhZG3DtzBC/o
	 JvTT88gsDsFy/7DPust2PjMj9HkDqtK6J8RTtfbsOl93Gd+O6DXEUvq8MdfXqITnD5
	 Ut9oIuufSU5mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EDC780F9E;
	Sun,  6 Dec 2026 15:11:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 320D936A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 23F1E406B2
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oHFsDz74W_Ko for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 64322406B0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aDDfBwwr
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 64322406B0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:17 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDtSx2qWqW41baDtTx6bWZ; Sun, 06 Dec 2026 16:11:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569875; bh=Adp1/Td4UsXGqI3iL+YGQ8ls4uSC+A/P8FOFu3YmRvo=;
 h=From:To:Subject:Date:MIME-Version;
 b=aDDfBwwrE1s+xOQNBehMpqj5vZYYjoBGbp/Q/D7Rvy3ABFwiFuSIE1+Wm3baR2zuj
 cbTcvQv8GopllnQ5773ZHtTYGbqawgr5oOpWu0WKWvYvR4jdA0WxyF9FFh7pPhgCQr
 +vL/wug199S8RcC4P8+XujiS+vaWtZgZgGOJqwTHghnq+czuNslWMVf3UHuXl7VtXm
 Ctn/tqEkfXshu6HvccaQvw+ibjJyM9AjESXdfN1maLhYsWnjGhEvIFGA2hfPxnAbsJ
 BRtWeGTyGIBlghV8HwTC1j4NBI5ACHfh9JtmIJ2O3sLxwMHLkrYi8wrNkxOp3mAHbX
 O7cxEouNd+U6w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:10:35 +0100
Message-ID: <20261206151114.2875348-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCgSwjYHETZxRv49L9qys+I/BWfZeZRrGDupI5B30EP1o1Q1to0gzgJh9Fwli82dUrXWo507XsnRkvMy6Fj2kBRBjKPyKCD413MjqpT+ZCjcjEvguqw6
 ejqzMfeJp2L/qSGqgSdyssGlmvaphTJVlv++J5FCcHas+V93gI1P4uPd9Kv7vCgWhQLKVYcuVLPGv+xtk3NpOzmT5CN8CQ1gDdiwHd7dEGvlHp5jZOPTqILm
 RtkaUcxta9CkKel6lS+EtHWcM3WWNHBAEQ3grlm5A+drxEr3rp8jOT8wzKXO0hm4AZHy18WoytV2azrw+dG8H6OlNfDEfv+R5SjJYMPeFmANkLvmkFa3kdte
 azd1uUIW5VbCoR2dCQ695aHNJytslx+f9V4fymUOx/lbpAj9p/ehTEvVraNVjb7dX4MEDXWuawPyf/ktGFcJyXqP/2LWnhiRsXvznH8VUApg/PlBob8xIAc/
 /TPG8qwBbgr+PoYj42ffaeAT/79K2TRD7U2jfcRqlRXatd81Nn5RON1TWJC6n9zneh1rPPw+jRYWCZqMiShzyMPkptwpEfUWtjC30mxN9eRQStquHMB5deI1
 N4XXMiR0OIitoggTz/jyuOYUlEnSIn4RqPONzZwtl8GybWLc0aCUrEeHzoKbfQtcYdFB0Li0AQQg9gNw8eaPpH4SriOfjbrp7a2rCFhLkvBbBmeokh3+REcA
 d8qsWRXqI3XniB8u5y2cfxyIvYNN3IkJATW5TWHZ7gcBgpDcZW0zltwkzb7TCWX3dWHvNdO0NRdnLAq2Jl+EP/sQv9+R4CsL4wu5q5wOWMdrluP6daORA0SA
 2rWqDhkNacD3r9OedJ3anPUWv72adrjaO9je3TQGMwGmgT0VNbPx1apbdjtHXI5i7fnvcNyDxJFh1AL745x8+eb6ZctVXL8VDsdfNRx47kzQwPS4QMoeJrhl
 C7S8V3sfkCjVXJHc/csqiWoGKBnFAlTYpbmOSEQVvBL38uxJ1pV0LuRxO6rqevVTh54Iolc1qdSqvjnmRaYLJpvcIykyBuoZtgcP7sofj66owswj1TknZEFN
 pEMBv3KHNmCGLq+adlVoqeo2MWAvwKVfFTtsBt6/x8pVWQfTdbuNKS/s6jNY1UQvGeYFUcXshmB6KBInWvnQwa7vnkN7bgSeCRHzYd+cNa4ARGQzTfjO5w45
 32kpcLUYEbCRTRTxuAGvL+GNU1aC77OUW9tLZZcDmHs=
Subject: [Buildroot] [PATCH 07/45] package/genimage: add patches to support
 IEC and SI units
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Edgar Bonet <bonet@grenoble.cnrs.fr>,
 Alexey Brodkin <alexey.brodkin@synopsys.com>, Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

genimage only looks at the first character of a size suffix and ignores
what follows, so MB and MiB are both handled like M, which is a multiple of
1024. Moreover holes rejects both of them.

Add local patches, submitted upstream, so that:

 - K, M, G and the IEC units KiB, MiB, GiB are multiples of 1024
 - the SI units kB (or KB), MB and GB are multiples of 1000
 - anything else after the suffix is an error

No genimage configuration file in Buildroot uses the notations that change
their meaning or that become an error.

Suggested-by: Edgar Bonet <bonet@grenoble.cnrs.fr>
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...iling-characters-after-a-size-suffix.patch | 48 ++++++++++
 ...-util-support-IEC-notation-for-sizes.patch | 68 ++++++++++++++
 ...util-support-decimal-units-for-sizes.patch | 90 +++++++++++++++++++
 3 files changed, 206 insertions(+)
 create mode 100644 package/genimage/0001-util-reject-trailing-characters-after-a-size-suffix.patch
 create mode 100644 package/genimage/0002-util-support-IEC-notation-for-sizes.patch
 create mode 100644 package/genimage/0003-util-support-decimal-units-for-sizes.patch

diff --git a/package/genimage/0001-util-reject-trailing-characters-after-a-size-suffix.patch b/package/genimage/0001-util-reject-trailing-characters-after-a-size-suffix.patch
new file mode 100644
index 0000000000..0c61761506
--- /dev/null
+++ b/package/genimage/0001-util-reject-trailing-characters-after-a-size-suffix.patch
@@ -0,0 +1,48 @@
+From c86e386cd8954630e968ae67470a97e381114015 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 30 Nov 2026 13:20:00 +0100
+Subject: [PATCH] util: reject trailing characters after a size suffix
+
+strtoul_suffix() only looks at the first character of the suffix and the
+callers ignore what follows. So '1MB' or '1Mgarbage' are silently handled
+like '1M'. This is misleading, especially for '1MB', which can be expected
+to mean 1000000 bytes.
+
+Fail if there is anything left after the suffix, unless the caller asked
+for the end pointer to handle the remainder itself. Note that this breaks
+configurations that use such suffixes.
+
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/pengutronix/genimage/pull/349
+[Giulio: backport to version 20, drop the changes to README and tests]
+---
+ util.c | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/util.c b/util.c
+index d1375dd..da23703 100644
+--- a/util.c
++++ b/util.c
+@@ -357,6 +357,7 @@ unsigned long long strtoul_suffix(const char *str, char **endp,
+ 	case '%':
+ 		if (percent) {
+ 			*percent = cfg_true;
++			end++;
+ 			break;
+ 		}
+ 		/* fall-through */
+@@ -365,8 +366,12 @@ unsigned long long strtoul_suffix(const char *str, char **endp,
+ 		exit(1);
+ 	}
+ 
+-	if (endp)
++	if (endp) {
+ 		*endp = (char *)end;
++	} else if (*end) {
++		error("Unexpected '%s' after the size suffix in '%s'\n", end, str);
++		exit(1);
++	}
+ 
+ 	return val;
+ }
diff --git a/package/genimage/0002-util-support-IEC-notation-for-sizes.patch b/package/genimage/0002-util-support-IEC-notation-for-sizes.patch
new file mode 100644
index 0000000000..d500e21b66
--- /dev/null
+++ b/package/genimage/0002-util-support-IEC-notation-for-sizes.patch
@@ -0,0 +1,68 @@
+From a47d0722ebf72f8da17e3882c5e69933f8c48f2d Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 30 Nov 2026 13:49:25 +0100
+Subject: [PATCH] util: support IEC notation for sizes
+
+Sizes can be specified with the suffixes 'k', 'K', 'M' and 'G' as multiples
+of 1024. The IEC notation 'KiB', 'MiB' and 'GiB' is unambiguous about that,
+so accept an optional 'iB' after these suffixes, for holes as well.
+
+The existing suffixes keep their meaning, so both notations can be mixed
+freely. Decimal units such as 'MB' are still rejected.
+
+Document all the suffixes in a new section of the README and add tests.
+
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/pengutronix/genimage/pull/349
+[Giulio: backport to version 20, drop the changes to README and tests]
+---
+ config.c | 2 +-
+ util.c   | 7 +++++--
+ 2 files changed, 6 insertions(+), 3 deletions(-)
+
+diff --git a/config.c b/config.c
+index f7e6eee..7c51f44 100644
+--- a/config.c
++++ b/config.c
+@@ -139,7 +139,7 @@ cfg_opt_t *get_confuse_opts(void)
+ 
+ /*
+  * Get an integer type option from confuse, but with an optional
+- * 'k', 'M', 'G' suffix
++ * 'k', 'M', 'G' (or IEC 'KiB', 'MiB', 'GiB') suffix
+  */
+ unsigned long long cfg_getint_suffix(cfg_t *sec, const char *name)
+ {
+diff --git a/util.c b/util.c
+index da23703..8c6b15d 100644
+--- a/util.c
++++ b/util.c
+@@ -323,7 +323,8 @@ void *xrealloc(void *ptr, size_t size)
+ 
+ /*
+  * Like simple_strtoul() but handles an optional G, M, K or k
+- * suffix for Gigabyte, Megabyte or Kilobyte
++ * suffix for multiples of 1024. The IEC notation (GiB, MiB, KiB)
++ * is accepted as well and means the same.
+  */
+ unsigned long long strtoul_suffix(const char *str, char **endp,
+ 				  cfg_bool_t *percent)
+@@ -347,6 +348,8 @@ unsigned long long strtoul_suffix(const char *str, char **endp,
+ 	case 'K':
+ 		val *= 1024;
+ 		end++;
++		if (!strncmp(end, "iB", 2))
++			end += 2;
+ 		break;
+ 	case 's':
+ 		val *= 512;
+@@ -960,7 +963,7 @@ int parse_holes(struct image *image, cfg_t *cfg)
+ 		char *start, *end;
+ 		int len;
+ 
+-		if (sscanf(s, " ( %m[0-9skKMG] ; %m[0-9skKMG] ) %n", &start, &end, &len) != 2 ||
++		if (sscanf(s, " ( %m[0-9skKMGiB] ; %m[0-9skKMGiB] ) %n", &start, &end, &len) != 2 ||
+ 		    len != (int)strlen(s)) {
+ 			image_error(image, "invalid hole specification '%s', use '(<start>;<end>)'\n",
+ 				    s);
diff --git a/package/genimage/0003-util-support-decimal-units-for-sizes.patch b/package/genimage/0003-util-support-decimal-units-for-sizes.patch
new file mode 100644
index 0000000000..2dc0a288ba
--- /dev/null
+++ b/package/genimage/0003-util-support-decimal-units-for-sizes.patch
@@ -0,0 +1,90 @@
+From 729b58eae656b51ff7232bc9c1989d3bc2abc387 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 30 Nov 2026 13:49:25 +0100
+Subject: [PATCH] util: support decimal units for sizes
+
+Follow the convention used by dd: 'K', 'M' and 'G' are the same as 'KiB',
+'MiB' and 'GiB', which are multiples of 1024, while 'kB' (or 'KB'), 'MB'
+and 'GB' are multiples of 1000. The latter are useful because the capacity
+of storage devices is usually given in decimal units.
+
+Note that up to version 20 these suffixes were accepted by accident, except
+for holes, as everything after the first character was ignored. So 'MB' was
+handled like 'M': configurations that rely on this get a smaller size now
+and must use 'M' or 'MiB' instead.
+
+A size in decimal units is not necessarily a multiple of the sector size.
+E.g. 1MB is rejected as the size of a partition.
+
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/pengutronix/genimage/pull/349
+[Giulio: backport to version 20, drop the changes to README and tests]
+---
+ config.c |  3 ++-
+ util.c   | 19 ++++++++++++++-----
+ 2 files changed, 16 insertions(+), 6 deletions(-)
+
+diff --git a/config.c b/config.c
+index 7c51f44..7e0b398 100644
+--- a/config.c
++++ b/config.c
+@@ -139,7 +139,8 @@ cfg_opt_t *get_confuse_opts(void)
+ 
+ /*
+  * Get an integer type option from confuse, but with an optional
+- * 'k', 'M', 'G' (or IEC 'KiB', 'MiB', 'GiB') suffix
++ * 'k', 'M', 'G' (or IEC 'KiB', 'MiB', 'GiB') suffix for multiples of 1024
++ * or a 'kB', 'MB', 'GB' suffix for multiples of 1000
+  */
+ unsigned long long cfg_getint_suffix(cfg_t *sec, const char *name)
+ {
+diff --git a/util.c b/util.c
+index 8c6b15d..495f01e 100644
+--- a/util.c
++++ b/util.c
+@@ -324,12 +324,15 @@ void *xrealloc(void *ptr, size_t size)
+ /*
+  * Like simple_strtoul() but handles an optional G, M, K or k
+  * suffix for multiples of 1024. The IEC notation (GiB, MiB, KiB)
+- * is accepted as well and means the same.
++ * is accepted as well and means the same. The decimal units GB, MB,
++ * KB or kB are multiples of 1000.
+  */
+ unsigned long long strtoul_suffix(const char *str, char **endp,
+ 				  cfg_bool_t *percent)
+ {
+ 	unsigned long long val;
++	unsigned int base = 1024;
++	unsigned int power = 0;
+ 	char *end;
+ 
+ 	val = strtoull(str, &end, 0);
+@@ -339,17 +342,23 @@ unsigned long long strtoul_suffix(const char *str, char **endp,
+ 
+ 	switch (*end) {
+ 	case 'G':
+-		val *= 1024;
++		power++;
+ 		/* fall-through */
+ 	case 'M':
+-		val *= 1024;
++		power++;
+ 		/* fall-through */
+ 	case 'k':
+ 	case 'K':
+-		val *= 1024;
++		power++;
+ 		end++;
+-		if (!strncmp(end, "iB", 2))
++		if (!strncmp(end, "iB", 2)) {
+ 			end += 2;
++		} else if (*end == 'B') {
++			base = 1000;
++			end++;
++		}
++		while (power--)
++			val *= base;
+ 		break;
+ 	case 's':
+ 		val *= 512;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
