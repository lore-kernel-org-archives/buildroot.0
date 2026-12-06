Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056CC606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RaAF8cC/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Jt4J/4C5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBADC606FD;
	Sun,  6 Dec 2026 15:19:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S-AoQ74az9rK; Sun,  6 Dec 2026 15:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA2EA6069F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570367;
	b=gpFoCg3A5ii1f3SjHkI1T2mQVK7Sjm/g2uMB2T4LoKjSNVsusljdXqo1hKGEVyiWhIQT
	 J4vdXH7XGvuaDTYXzQwJhql42STf7zO4GRqbrhoW2KVE1j2oK67xxETBL+hH4TkPYKdGv
	 +fGqCXebpEhOylnEXrn68oajAYqMrLYK4xEM1sVT+OnkZEyTv3+zCkPXbkv8CtnzibV7t
	 9SDVqJVi654JVXv+a5Ay9o1Nt769e2z5i2QNh4EChoIiHlh2rpvULB59IDvJMwKWTsLdf
	 23zcguFk8/ePIRlZKQtBTeZBtCaRSa0C/hWsaNJpWAU9nsFH71I0lYlqKQCZOIpJylQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TSghLXj57v4DfyUvpYKGz2DOvriTKFM62AGpK1GcJE8=;
	b=cvfdJJ4FbimEDNgYvbnPeezPxoVtnj6GUPzhjJX3tl7YDg8l010P+ycPpydfQemqZ1KM
	 p7RFB3BydfwK/xk0B//16WUK6/li47KYVvi1qShIf6XmnRJePgmx7BXcefZU8uvUUdhHy
	 S2Qort7p2xVj6pZMvP+Nokgs1yi/4jB+08VN/CPYB8/DuHPAO/ZPPuFdXJZbmrKi3UNRX
	 X6kQ7SuYrUlwQjwRfO/Tw+yH7I1sMLitZEqnIId+pcT5HA/YlPNOAz6T5devylhAeVZ+1
	 qEGzvEHaXGuq5axnWJNxfncLjMRNMYKlzeo+ZaM/KhtZEOg3FmAUdkb6RXAxtfbRGkg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="Jt4J/4C5";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570367;
	bh=TSghLXj57v4DfyUvpYKGz2DOvriTKFM62AGpK1GcJE8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=RaAF8cC/eDlC/42Zz3w3iU1YAq0uOx9IKSOQyqyolRPHOGov7ZeD5H+UOLWyl+i2p
	 1db7oxStn15T79Xo7N+k5nAbM1LZr7XNJ3edtjl1mhyHMmisngIaSwn98++crRnBiE
	 xec+IXkGAdbm+BrFDYVJB2fWmFzWgD50n6xlr+xbYekcaUjRmTSLd1vIq8Z10YqwPD
	 kRThYDFXzlDzf6tSm/0ATmTUHTklAI23iOCFLZlhEXXQaYpMhquXwmxmXttgd0paWB
	 HATQqrSYD9+KIOrNCda6alNXJ8c+BsA+xsuFYZiWrNjixPGsM1maWE7eguMAS7Mrki
	 gx0hRr7V6MQkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA2EA6069F;
	Sun,  6 Dec 2026 15:19:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4782676B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D9B76067E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VkBeP3rezYMt for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:19:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2756A605E1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Jt4J/4C5
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2756A605E1
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE1HxucdqmE5TaE1Ixh98o; Sun, 06 Dec 2026 16:19:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570361; bh=637sXYkfQ8qp+LQmBVPAgCTi4/HrFHEEMxwznS109pE=;
 h=From:To:Subject:Date:MIME-Version;
 b=Jt4J/4C5eO73JKMTK4DDvXpSz87roC110JK2PRhVgZOFJ0S6+ChM/m/t21lxwqeLy
 ipNwWNCESUXa7uFKBYO5J/yygIZA5XpmhvG8OV3cW6+SO9cpd1Z0cIO4upAuy4N3mA
 4KXSM68LGDefzOXhot6RMXAb++gzAtAwEEDeWz2gzVvmJKEuXMnWCUdS/pMjcof/dA
 e9T1rDK29/31Rr3NhjfNrZXRM2eDzQxEukPhpx3CnCDUHIqvySHwObwSVIwXBSOOqJ
 HgwBzvo/BbE4NHaTFCZ3vmh5lVDNJ8VlJm01w5x9iTZScJ2o+pxM9Jcz5TI4YwlFl9
 iHrW5lNn7ThTg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:19:17 +0100
Message-ID: <20261206151919.3238254-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP4iDUZb2QIn46MHSKjBK7e6GxHCdAih+DSrpziLE2U3PQ75XIggi5Dt0B6cOnNE+qI/DJ23LL2AK16TciX+3qlBFtnCUZ+jRtIsNikqqY2CzWrJWHT7
 BhTQWHKtdChp6bZfFA4fLNeOpitAixyRDbWvY+G0b4oYNlIHzwG4VWXjZTg5KOxJ25EgjJVT7Lf7zHc4LuqpwDmP+Z6NCpDKdcjagqey/H8urObAHVdeM6FJ
 3E9AulAGbZJ9AJ9aRasEXyOxWS6TcRQIq+VKzSeyb+jmDEUQZ3GlcRrlCmyq88pHHQ6JiniQ1TjamnIAGKm+55Jc7Rem9LLZfb4vdBVMKZAauusOE+mcNLpN
 f6ky68WpDBNjqw+oDXiDTWDD1uPA/zuvgBktDbavabG0doSDJ1VX+bS647hMzgb7jVoStjC1oGeAK4NdobRPEQCu/YU35sZxeeL8NqDFyo2z2IDysR3iq0QK
 aU0Nng4V/zYbW27XK45uIQ9QdX8dXjruivZP1os3Yl8Uq64eV7MgfHtFRAfRafmUQ7m+z23D6fApzyNTH65Wu3AhX/Q/aMiJo5gWo26UpjGlaKa0qPR6bhyk
 ATiM6JSRqoG7VqtQnRcV1PG3VCePJp1mzSmy/NO9/neefVL6Hnb/IsYqDm5a5wQ2fOvzbEDrI3ng4TPZjhdC9+GLnGQ6DLwbfLl9F3MPStO+Cgh5iUjpzJfm
 XBZOp8NdtnHwYJcxvYml+twTU/qs/M1RPuLirOYOAKWxymWp1Qnfsl31KZmhEpgQp2lOuKFXdDxfopkETdRrv8QBHoytHSW0vFGUKnNFNgrpm26cy9I+8LAV
 iw20Zq7UUFeCGHisTCixAijqTY22cqxpnfmdnyWk8PDZnTiGGT5umLuCOEtUsarcSwVkELN3HP0R0BMcuEaHyCIZsLza/Grr1qbGuvwf8y2AQWfhOh+KQHUy
 sh+LBON+/fFX2hi9S7A5HWIj0dH/A6Pq6bzFigSItyl6C/3P+S2M2SEDOpRgRxTsOX43OhzU1WNwK5As15IDepXMaTT0AP5mIQSVsdBaQmnVsYxARqtctHaj
 DB09FfWPzwXFqIyQJ4HT6yAKUFS01wjfFnjJkPikVtZmIcMufaIj6d6bFgltXWjGahKiiANralFyP6gmnSeR3O6U/+IrG9jXnSdsEyOAMISmT46wwCNHDyb5
Subject: [Buildroot] [PATCH 43/45] utils/check-package: require IEC units in
 genimage*.cfg comments
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K, M and G are multiples of 1024 in genimage, while KB, MB and GB usually
are multiples of 1000, e.g. in dd and for the capacity of storage devices.
So require the IEC units KiB, MiB and GiB in comments, that are unambiguous,
and update the manual accordingly.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 docs/manual/writing-rules.adoc             |  6 +++--
 utils/checkpackagelib/lib_genimage.py      |  6 ++---
 utils/checkpackagelib/test_lib_genimage.py | 27 +++++++++++++++++-----
 3 files changed, 28 insertions(+), 11 deletions(-)

diff --git a/docs/manual/writing-rules.adoc b/docs/manual/writing-rules.adoc
index a992a7705c..e30008e328 100644
--- a/docs/manual/writing-rules.adoc
+++ b/docs/manual/writing-rules.adoc
@@ -195,8 +195,10 @@ image sdimage.img {
 * Allowed notations for +offset+ and +size+ options are: +G+, +M+, +K+
   (not +k+).  If it's not possible to express a precise byte count
   with notations above then use hexadecimal +0x+ prefix or, as last
-  chance, the byte count.  In comments instead use +GB+, +MB+, +KB+
-  (not +kb+) in place of +G+, +M+, +K+.
+  chance, the byte count.  In comments instead use the IEC units +GiB+,
+  +MiB+, +KiB+ in place of +G+, +M+, +K+, since these are multiples of
+  1024, while +GB+, +MB+, +KB+ are multiples of 1000. For example:
+  +size = 16M # 16MiB+.
 
 * Every +partition+ of a GPT image (e.g. +partition-table-type = gpt+) must
   explicitly set +partition-type-uuid+. It must not be double-quoted. Buildroot
diff --git a/utils/checkpackagelib/lib_genimage.py b/utils/checkpackagelib/lib_genimage.py
index a052d31eff..2af18b104b 100644
--- a/utils/checkpackagelib/lib_genimage.py
+++ b/utils/checkpackagelib/lib_genimage.py
@@ -49,8 +49,8 @@ class _Structure(_CheckFunction):
 
 class CommentUnits(_CheckFunction):
     COMMENT = re.compile(r"(?:\"[^\"]*\"|'[^']*'|[^\"'#])*?(?:#|//)(.*)")
-    UNIT = re.compile(r"\b\d+ ?([kmg]b?)\b", re.IGNORECASE)
-    ALLOWED = ["GB", "MB", "KB"]
+    UNIT = re.compile(r"\b\d+ ?([kmg]i?b?)\b", re.IGNORECASE)
+    ALLOWED = ["GiB", "MiB", "KiB"]
 
     def check_line(self, lineno, text):
         comment = self.COMMENT.match(text)
@@ -58,7 +58,7 @@ class CommentUnits(_CheckFunction):
             return
         for unit in self.UNIT.findall(comment.group(1)):
             if unit not in self.ALLOWED:
-                return ["{}:{}: use GB, MB or KB in comments ({}#writing-genimage-cfg)"
+                return ["{}:{}: use GiB, MiB or KiB in comments ({}#writing-genimage-cfg)"
                         .format(self.filename, lineno, self.url_to_manual),
                         text]
 
diff --git a/utils/checkpackagelib/test_lib_genimage.py b/utils/checkpackagelib/test_lib_genimage.py
index 8e2943b1af..c6c14b75f5 100644
--- a/utils/checkpackagelib/test_lib_genimage.py
+++ b/utils/checkpackagelib/test_lib_genimage.py
@@ -10,7 +10,7 @@ CommentUnits = [
      []),
     ('good',
      'any',
-     '# 1MB - 8KB, 2 GB\n',
+     '# 1MiB - 8KiB, 2 GiB\n',
      []),
     ('no comment',
      'any',
@@ -24,21 +24,36 @@ CommentUnits = [
      'any',
      '\timage = "a#4M"\n',
      []),
+    ('SI unit',
+     'any',
+     '# 1MiB - 8KB\n',
+     [['any:1: use GiB, MiB or KiB in comments (url#writing-genimage-cfg)',
+       '# 1MiB - 8KB\n']]),
+    ('lower-case IEC unit',
+     'any',
+     '# 1 kiB free\n',
+     [['any:1: use GiB, MiB or KiB in comments (url#writing-genimage-cfg)',
+       '# 1 kiB free\n']]),
+    ('IEC unit without B',
+     'any',
+     '# 16Mi\n',
+     [['any:1: use GiB, MiB or KiB in comments (url#writing-genimage-cfg)',
+       '# 16Mi\n']]),
     ('lower-case',
      'any',
      '# 1 kB free\n',
-     [['any:1: use GB, MB or KB in comments (url#writing-genimage-cfg)',
+     [['any:1: use GiB, MiB or KiB in comments (url#writing-genimage-cfg)',
        '# 1 kB free\n']]),
     ('no B',
      'any',
      '\tsize = 1K # 16M\n',
-     [['any:1: use GB, MB or KB in comments (url#writing-genimage-cfg)',
+     [['any:1: use GiB, MiB or KiB in comments (url#writing-genimage-cfg)',
        '\tsize = 1K # 16M\n']]),
     ('mixed',
      'any',
-     '# 1MB + 16mb\n',
-     [['any:1: use GB, MB or KB in comments (url#writing-genimage-cfg)',
-       '# 1MB + 16mb\n']]),
+     '# 1MiB + 16mb\n',
+     [['any:1: use GiB, MiB or KiB in comments (url#writing-genimage-cfg)',
+       '# 1MiB + 16mb\n']]),
     ]
 
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
