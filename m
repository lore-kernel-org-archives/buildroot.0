Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6735606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 07:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BQp2PZNU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 681C080C64;
	Tue, 22 Dec 2026 07:17:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id skcbjHjxqXEO; Tue, 22 Dec 2026 07:17:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BF3580AD0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797923828;
	b=buzqu2Vd47qTpy5UrJp8EXU1s3AlH4KBjtf01kMlZLgIkUS2bNOJrkri9iLEZAw9PfYp
	 uerIpNVgsVE7VsGA5wPLzcU25tV8oAQpIlekTvofVL2uShvVkFG+vDPPjYcLBcUmsx6Cu
	 eJ9ZvmiJXWN1y5pZGlBWZfVtpMojiDuSV3UpUDAlGFpol73GbRsm76Gkh9KPf6yoA3I31
	 jQZ6DweuXH4QOGxnQbwKKP9pDZTbDhhbvoQe6FZ3L5NNGggOHnk8V25w96umYW/4ZQXaY
	 T7v5pkRkDayzp5oKnq3jkdknWmQLCrOv3F6Sw7WOv1rI9Td9Nl5KSxWgoSzCJF4HIHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797923828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OVUtF6JYu7KX/LX2fDi7RwkEogREdsxldb6tEdoHq9g=;
	b=tDA9OjTsBya+qg9DalBNfjAqHLlbNhW5CLKJ0qR+yj/JV0z1PIWJGaiNWwRHjPt3rQ/M
	 TL34UPjfkCNTad6jH862tuh7qh5Q9T4+xjXKvHZKFWQZjPPh9z+ybA9tDLS4vg/SLE0Iq
	 F7dPOTDui7O6ADSyKz4eioCbRHl7T/LvjPucXKLLGkayPp7gzpCVZbzXuqeS+c/C+tzhy
	 C9zIpbbbeXaSsDKpsDRoAzMm9qKok98gn63Zu4BvDjDuBENaYrYTHWfLNjqEoqUQbsIPR
	 owQ4wxmUTny2N/eru8zgHqOcWWCAoqya4+C0QbbC4rmmy3DkdNgMvdMNT/3/JdNDINA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797923828;
	bh=OVUtF6JYu7KX/LX2fDi7RwkEogREdsxldb6tEdoHq9g=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=BQp2PZNUz2ETbA2qB/7fz4D+1HVdHpDJFauqKRSytZ2buHQheohs0iHJa64ysWTLo
	 /CWiMMSGOZaHcq4RzUjymLWfLJAoIG1Gxt9JpL3dMhY+TP+TJkgP+xnqYWl/DMIcBW
	 neLAWHtsgQAdf1XjP4VqpHwodurlqN2EvXaazydDOx32wwP5u5rcuchNdXrs/ankz6
	 dto9R4wtTljpvw30rxYokzqownvRQ9SC2HndVTgKHVA5F7eXQEAJfUqDbUn4bqXwYb
	 YF294P2hS6XxkU7m+ROzzhiEsKxko+u/NasxvYtqWVtPxTKfWR3gcuiRcrWQU2yT4A
	 LpzW9Kq/UEc/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BF3580AD0;
	Tue, 22 Dec 2026 07:17:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AB24435E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:17:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9C8D9401C7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:17:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PasQLuGn3wpS for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 07:17:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C2C0540111
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C2C0540111
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:17:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 47F861814BD; Tue, 22 Dec 2026 08:17:00 +0100 (CET)
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 08:15:58 +0100
Message-ID: <20261222071558.2130364-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] support/testing: add protobuf runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a small runtime test that uses protoc to compile a protobuf
file. Then use the generated header to serialize and dezerialize
data. Also try to deserialize truncated data.

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot
---

Tested in Pipeline:
https://gitlab.com/heinemml/buildroot/-/pipelines/3229476373

---
 DEVELOPERS                                    |  2 ++
 .../package/br2-external/protobuf/Config.in   |  1 +
 .../br2-external/protobuf/external.desc       |  1 +
 .../package/br2-external/protobuf/external.mk |  1 +
 .../protobuf/package/protobuf-test/Config.in  |  5 +++
 .../package/protobuf-test/protobuf-test.cpp   | 36 +++++++++++++++++++
 .../package/protobuf-test/protobuf-test.mk    | 26 ++++++++++++++
 .../protobuf/package/protobuf-test/test.proto |  9 +++++
 .../testing/tests/package/test_protobuf.py    | 23 ++++++++++++
 9 files changed, 104 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/protobuf/Config.in
 create mode 100644 support/testing/tests/package/br2-external/protobuf/external.desc
 create mode 100644 support/testing/tests/package/br2-external/protobuf/external.mk
 create mode 100644 support/testing/tests/package/br2-external/protobuf/package/protobuf-test/Config.in
 create mode 100644 support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.cpp
 create mode 100644 support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.mk
 create mode 100644 support/testing/tests/package/br2-external/protobuf/package/protobuf-test/test.proto
 create mode 100644 support/testing/tests/package/test_protobuf.py

diff --git a/DEVELOPERS b/DEVELOPERS
index ef390db767..9e890e2df8 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2507,8 +2507,10 @@ F:	package/sdbus-cpp/
 F:	package/spdlog/
 F:	package/sqlitecpp/
 F:	support/testing/tests/package/br2-external/boost/
+F:	support/testing/tests/package/br2-external/protobuf/
 F:	support/testing/tests/package/br2-external/sqlitecpp/
 F:	support/testing/tests/package/test_boost.py
+F:	support/testing/tests/package/test_protobuf.py
 F:	support/testing/tests/package/test_sqlitecpp.py
 
 N:	Michael Trimarchi <michael@amarulasolutions.com>
diff --git a/support/testing/tests/package/br2-external/protobuf/Config.in b/support/testing/tests/package/br2-external/protobuf/Config.in
new file mode 100644
index 0000000000..592781008a
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/Config.in
@@ -0,0 +1 @@
+source "$BR2_EXTERNAL_PROTOBUF_TEST_PATH/package/protobuf-test/Config.in"
diff --git a/support/testing/tests/package/br2-external/protobuf/external.desc b/support/testing/tests/package/br2-external/protobuf/external.desc
new file mode 100644
index 0000000000..cbd5ad80f8
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/external.desc
@@ -0,0 +1 @@
+name: PROTOBUF_TEST
diff --git a/support/testing/tests/package/br2-external/protobuf/external.mk b/support/testing/tests/package/br2-external/protobuf/external.mk
new file mode 100644
index 0000000000..d87d3476d7
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/external.mk
@@ -0,0 +1 @@
+include $(sort $(wildcard $(BR2_EXTERNAL_PROTOBUF_TEST_PATH)/package/*/*.mk))
diff --git a/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/Config.in b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/Config.in
new file mode 100644
index 0000000000..d739e5e802
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/Config.in
@@ -0,0 +1,5 @@
+config BR2_PACKAGE_PROTOBUF_TEST
+	bool "protobuf-test"
+	depends on BR2_PACKAGE_PROTOBUF
+	help
+	  Test host protoc and the target protobuf-lite library.
diff --git a/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.cpp b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.cpp
new file mode 100644
index 0000000000..2d90bede25
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.cpp
@@ -0,0 +1,36 @@
+#include <iostream>
+#include <string>
+
+#include "test.pb.h"
+
+int main()
+{
+	TestMessage message;
+	message.set_name("Ada");
+	message.set_id(42);
+	message.add_scores(7);
+	message.add_scores(150);
+
+	std::string serialized;
+	const std::string expected("\x0a\x03" "Ada" "\x10\x2a\x1a\x03\x07\x96\x01", 12);
+	if (!message.SerializeToString(&serialized) || serialized != expected) {
+		std::cerr << "Failed to serialize message\n";
+		return 1;
+	}
+
+	TestMessage parsed;
+	if (!parsed.ParseFromString(serialized) ||
+	    parsed.name() != "Ada" || parsed.id() != 42 ||
+	    parsed.scores_size() != 2 || parsed.scores(0) != 7 ||
+	    parsed.scores(1) != 150) {
+		std::cerr << "Failed to parse message\n";
+		return 1;
+	}
+
+	if (parsed.ParseFromString(std::string("\x0a\x05" "A", 3))) {
+		std::cerr << "Accepted a truncated message\n";
+		return 1;
+	}
+
+	return 0;
+}
diff --git a/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.mk b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.mk
new file mode 100644
index 0000000000..d86cc09498
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/protobuf-test.mk
@@ -0,0 +1,26 @@
+################################################################################
+#
+# protobuf-test
+#
+################################################################################
+
+PROTOBUF_TEST_DEPENDENCIES = host-pkgconf host-protobuf protobuf
+
+ifeq ($(BR2_TOOLCHAIN_HAS_LIBATOMIC),y)
+PROTOBUF_TEST_LDLIBS += -latomic
+endif
+
+define PROTOBUF_TEST_BUILD_CMDS
+	$(HOST_DIR)/bin/protoc -I$(PROTOBUF_TEST_PKGDIR) \
+		--cpp_out=$(@D) $(PROTOBUF_TEST_PKGDIR)/test.proto
+	flags="`$(PKG_CONFIG_HOST_BINARY) --cflags --libs protobuf-lite`" && \
+		$(TARGET_CXX) $(TARGET_CXXFLAGS) -std=c++17 -I$(@D) \
+		-o $(@D)/protobuf-test $(PROTOBUF_TEST_PKGDIR)/protobuf-test.cpp \
+		$(@D)/test.pb.cc $(TARGET_LDFLAGS) $$flags $(PROTOBUF_TEST_LDLIBS)
+endef
+
+define PROTOBUF_TEST_INSTALL_TARGET_CMDS
+	$(INSTALL) -D -m 0755 $(@D)/protobuf-test $(TARGET_DIR)/usr/bin/protobuf-test
+endef
+
+$(eval $(generic-package))
diff --git a/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/test.proto b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/test.proto
new file mode 100644
index 0000000000..46c7a9b147
--- /dev/null
+++ b/support/testing/tests/package/br2-external/protobuf/package/protobuf-test/test.proto
@@ -0,0 +1,9 @@
+syntax = "proto3";
+
+option optimize_for = LITE_RUNTIME;
+
+message TestMessage {
+  string name = 1;
+  int32 id = 2;
+  repeated int32 scores = 3;
+}
diff --git a/support/testing/tests/package/test_protobuf.py b/support/testing/tests/package/test_protobuf.py
new file mode 100644
index 0000000000..4597a6226b
--- /dev/null
+++ b/support/testing/tests/package/test_protobuf.py
@@ -0,0 +1,23 @@
+import os
+
+import infra.basetest
+
+
+class TestProtobuf(infra.basetest.BRTest):
+    br2_external = [infra.filepath("tests/package/br2-external/protobuf")]
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_PROTOBUF=y
+        BR2_PACKAGE_PROTOBUF_TEST=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", img])
+        self.emulator.login()
+
+        self.assertRunOk("/usr/bin/protobuf-test")
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
