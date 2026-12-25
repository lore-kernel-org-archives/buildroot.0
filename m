Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E659C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vkky1hz2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bMcGiFSZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2DE640672;
	Fri, 25 Dec 2026 11:08:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wxQZJJxOLvtP; Fri, 25 Dec 2026 11:08:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D223440506
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798196895;
	b=LDm4wuWExONK/6tgbZojwA72IPjWE71RBWv7JRWkzo8R/83GlKw4FueCu92x7T69wZPk
	 EoyvqbO5S+9ie6xRX0a84FJ6W1Eyd926VpI7PIN4vEYcuwJ+WiRUxHN8UV875Akx100mI
	 k4Uu3BKByID+CpVDSbAAfowRla+Rlbvnfb3Kz4eOr1RGKWd8uHhX/fVQbKqgeNWqD+zSR
	 evZYAKGGZMFJTtFa6vYcSRFIdr+Dc5vj9t1NhZIWHomHAYLYnuSu0H7ABm5Nv1Szug9X9
	 8c3hsbUjLa7iWGWGXZSu/enoGGOrAzFYV3sRyu1aeqRMBsFCn4y1ckTTGyK/l4DZXZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196895;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cYJ/2kVUQuzEcjhIJQQxeP5WdBebC1DConDcU/N3Zh8=;
	b=L39cNDtF9MJIPkKzfz6lY7xtYKIlZ09yO0kov1+TJ/4w+Du41KOjqFyVI0fq9Rjii9ah
	 M5c48bphqK1tTtN5P56GZhPIR22+CjCUpcioCO7ZCP+nEeCR6VDSICq2MYEOn3dy6hfoQ
	 Vq3dyqxLwRXwK5bVmFuXoAsezCuO7b6inTxCUsSAuf8vrzleVVMweIhWqw8ecu6IBoutv
	 zpN2TZbvOAyEXaaBLTZqGqxaR7i5FbJO+d6o3OVX5O5Umc2uw5mGAcVvUZZmzH4pxyteL
	 3bineac91HFKozyd1unqwhujYAyXgSpqjZzQMxcZhHkBRjL3nFY9JT2LMKfNsadLuKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798196894;
	bh=cYJ/2kVUQuzEcjhIJQQxeP5WdBebC1DConDcU/N3Zh8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vkky1hz2vPLWOqL03/7IB/GGnhMIFlh32Js11th2yI5lbmP4OFuraM4b5nVJtlzer
	 nwa8C25cjMR7tJCkXxknltOGvXLlU76QOoiPN6HXZV84FRGLP2VaKbxLObqWt1Eoju
	 EFkAA5o1L1SfBNNBSWM7KtRSpWAoZjtWL6RZpf4x7eNi/GSHv1EyK9IDuK0fK+de7o
	 P4PE4OxJs0ZtAMs6aX2pmzPw8djATIqiRPN43oXIQFLEC2Do6yTTztEEDgS7bbG3iF
	 3bJNYVUF85WweGC9pAPa4z0c3qP98MPesj83FzFzpGA0T701LXJbOOqkJUJzqPp+f3
	 afCnCyqMjsP5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D223440506;
	Fri, 25 Dec 2026 11:08:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FA2C3C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 056C7605C7
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UlDKBl8zoSMF for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D749E605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bMcGiFSZ
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D749E605D2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h39VxwAkyct6mh39XxErpS; Fri, 25 Dec 2026 12:08:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798196883; bh=kTE0Rb3WO+nd6lYfpC+330AIqY2pNIzg+i3HKDzEJPA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bMcGiFSZ/IzAFS1O/xbsSba/73v2nLilvu8XC6vQek6cDM6XpeIuc4D0cEM6UT56Q
 9ENOueRM3pZ3hqyjiBk+5YZdQ4hXLJWDyzhvAiUX3oiC0vObuPiHSgHNUvcuPthBpq
 Sp66gCyB64NFWcQeEes3yyCmDu/Xko6Shm3rG5daISqp2f90JZgLyERSV6IQ52vhps
 X+uoIVCUW6BVjNYoVIV7Yj5cTgP3eu5BKm30x8P8bp0JopWe8Rsfb6/W43VIFGp+oR
 J0VZRZnRynyWzFrU3VbqCvoByVpiGFw0JTxyafE6msmMsunuw70pFUjxepfYHTmOyd
 GVJcM1kQIsYwQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Fri, 25 Dec 2026 12:07:49 +0100
Message-ID: <179819686952.2501686.9621766967338164415@benettiengineering.com>
In-Reply-To: <0b01ee0f348a1b9a75870c80c5b5b729@free.fr>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
 <de8c12ebb4e3a345cffb6b6e21b163a7ab2bb385.1797096534.git.giulio.benetti@benettiengineering.com>
 <0b01ee0f348a1b9a75870c80c5b5b729@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJIwQdKEFkIG8Jy3lg+RDViWIO/itW0+wQZDLEBcI7zy9uVAvDIolWf7LVAldiTO0KL8saOWRbbOVdOtl0yO1BBSzJoCiM9kfX04/24fScGojWO+Uh+F
 QYmkp/ZYd4tOycM7wMMDDeBvIgVk5KvYYzKm4SMnbKTEzHt/oHHyrjGglgwca9xRcXyWJ8+J3wl8LslPJ5MMNXTDd3SNflAem7Fal6p06hUwA1OXQ3rsh3eS
 lqVwKJznpOovBgpQPlzkDA==
Subject: [Buildroot] [PATCH v2] support/testing: add zlib-ng runtime test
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

Use zlib-ng as zlib provider and pigz as zlib user, with the common
compressor test. Also check that libz.so is zlib-ng and that BusyBox
gunzip can decompress the file.

The test runs on an ARM926EJ-S, that has no FPU, so it also checks
that zlib-ng doesn't use VFP instructions.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Use the common TestCompressorBase class (suggested by Julien)

 DEVELOPERS                                    |  1 +
 support/testing/tests/package/test_zlib_ng.py | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 support/testing/tests/package/test_zlib_ng.py

diff --git a/DEVELOPERS b/DEVELOPERS
index a507893705..c817484bf4 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1423,6 +1423,7 @@ F:	support/testing/tests/package/test_util_linux.py
 F:	support/testing/tests/package/test_util_linux/
 F:	support/testing/tests/package/test_vim.py
 F:	support/testing/tests/package/test_wireshark.py
+F:	support/testing/tests/package/test_zlib_ng.py
 F:	toolchain/
 
 N:	Graeme Smecher <gsmecher@threespeedlogic.com>
diff --git a/support/testing/tests/package/test_zlib_ng.py b/support/testing/tests/package/test_zlib_ng.py
new file mode 100644
index 0000000000..8e74b745b9
--- /dev/null
+++ b/support/testing/tests/package/test_zlib_ng.py
@@ -0,0 +1,26 @@
+from tests.package.test_compressor_base import TestCompressorBase
+
+
+class TestZlibNg(TestCompressorBase):
+    # zlib-ng is built with the zlib compatible API, so it provides
+    # libz.so for the programs using zlib, like pigz.
+    __test__ = True
+    config = TestCompressorBase.config + \
+        """
+        BR2_PACKAGE_ZLIB=y
+        BR2_PACKAGE_ZLIB_NG=y
+        BR2_PACKAGE_PIGZ=y
+        """
+    compress_cmd = "pigz"
+    decompress_cmd = "pigz -d"
+    compressed_file_ext = ".gz"
+
+    def compress_test(self):
+        # Check that the zlib library is the one from zlib-ng.
+        self.assertRunOk("grep -q zlib-ng /usr/lib/libz.so.1")
+        super().compress_test()
+
+    def check_integrity_test(self):
+        super().check_integrity_test()
+        # BusyBox gunzip has its own inflate implementation.
+        self.assertRunOk(f"gunzip -c {self.comp_test_file} | cmp - {self.ref_file}")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
