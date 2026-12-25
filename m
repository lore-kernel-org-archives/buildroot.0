Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B1B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qeKDcxOm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=by/deVsa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B31E760718;
	Fri, 25 Dec 2026 10:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P3wZCPFogXjX; Fri, 25 Dec 2026 10:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D1C8960A42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194089;
	b=bhnLlh6HNYjo1ej+783iDgrcBOlsPHrkqOt62wSFTRVeSvhUS+pYgtxC2NZtehj5O7X1
	 hj4zTj34diL15DObsgb94AbXwNZvcTbth1xKuA80qYJ5RppDmCUlm5zYKNeWYYiHA0tR1
	 uaVDN/oMYSJmN/ffcKwjTfTP8Fh7eMvZpW+CImk6W3yE6chr+qp4XUnf8VEMM1C21Gn4H
	 df6cDpd5dF1crnl/QSXeNMZ/D9rbOCL40n2S4Pw3p67SE0UXSzICidg++Lr0QRxZ2BviE
	 RzPx/8rRXvchPepD/UeH/3uTjbNB8Ad55EYsYCaOgmGCnmku6Te5VayVeQF9C5wB6pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wbRtcKtJsr/JWCeMO7w6dRrc7aHann9q1PsJsTFDgnk=;
	b=fhIbpO75QMyevpK3LuP0lZ0LMV8Gjf7n8DhBKt5gunCV6qlWh67lLKMMLY2Of/mpdzEd
	 LlLR4k1FzY1OXzlGxVuamaD1DrUE48baRXOsjIr7DBD621ieKCsFxi1oQ/cdS7DzTX14s
	 FXrjYHSvHZntki16esr1L9mtCCz8TkV7EHAGuA+EK9YE2mEd46FIdtba1ZQa5J8BwkpqZ
	 DhZHHeVIyvEtZFNv1nhi7vta95lX41D3JzHY3wNPp6lgweUgEhzzQVtc/uaUADvXQTkTi
	 Z9n5F4RMZ4GrjwTVU6Ahwk1Z7qaMdq8Dnf8jYCJt45/WranoIDwOouKXKfIQ8JwpRUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194088;
	bh=wbRtcKtJsr/JWCeMO7w6dRrc7aHann9q1PsJsTFDgnk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qeKDcxOmV6fJiwPDml7E/KpL0GTK5zJ0wx/cFoQShSeMmfLHMhJFdnowjKhsxC78I
	 gfOhzz3ph76/YkIIwAHHaXSlhAjLIG7kLR8C42vOoMc3cntxoQzR7q/fF2LDLcTXGG
	 is06bf8QDFWBaP4K8L4JTSsjVhV1FY7+IgQXD4+P72YYly+Ddn/k576mtVgtEGMXLt
	 aq0SkTbMvCCUKWfNLf88mDKr7UMuMmu5fdwpyDNuwuODn1yASrSRTiLBycy9u+0xAM
	 1HZhf0MvlngGyCcZ6plZZTD6gfPDPpT2MITKuhDwm+ummASoSsoa8EswcYVLkq6+Qz
	 IbeqKcIPk5vPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1C8960A42;
	Fri, 25 Dec 2026 10:21:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 341723C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0261F80E81
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q-kRUusBznA3 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C375680DFA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=by/deVsa
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C375680DFA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QLxvmrdct6mh2QLxEia1; Fri, 25 Dec 2026 11:21:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194081; bh=wDD7rY7Rrk535LZFN0LOeBfRnl4RuG8wJSgIM/mb6pc=;
 h=From:To:Subject:Date:MIME-Version;
 b=by/deVsa1Y0hkFDX0tCf/Sk8PQQu6c0vZ87oWJGbTK3q5lDA0lUsuJOwwy/M+WfdB
 1jF+htBFvvHCZyoAzH+7sYJ0r/aMse5FlSJyqHJ8JaG/fWV+dz+qH8J+RIgKps6B3V
 pf+GhXqkCGy6ivnn5fqYzJDpzyiXdJcx7L0KKRWVdw1RE5majDMSK1UMg4pz8aiS1X
 X9qMb0OTI1+Rd+X3a5fYoS1AbDbGKjaPlo1DUxbcRDNzS6hi6PL6WQ25YTAsMbX/K/
 6xwKMlnn8Sx3sajzSPrnn8HoQziZto3637+2NWFpSOSGfZJ5aNR6F49bYVuC5CX9C6
 txDwbsFq3eV8A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 11:20:41 +0100
Message-ID: <20261225102048.829656-7-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8mUXH404L8BEcZap35nC7IxRuSoEt5lcDZMY5SzWTBIqoSus8JulQ7HGeHa/cXqQBs6mGpvp+n5P351BIDWNeBQ82qTgq55HOnW+QYnegoXFY6tkWg
 0sDZQ2tAJbfsncvg/MhWRKn6bIGWf+6D2U5JyK9hwRXB5THq17bxsqLXc/JJaoZY14lmyT6p8vAaUs9OfhI7xA3WXH04EPKK/BUCx5wjb39ila9casXhNQm2
 azI1i3Fdj6G46vrBVTY0bJVSj5QY3I40sJ4ath5NrMhi91OYLswwbg/oma2mcQrE
Subject: [Buildroot] [PATCH 07/10] package/asterisk: preserve the host
 menuselect binary
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Asterisk's configure can reconfigure menuselect, updating autoconfig.h.
This triggers a rebuild with the target compiler. Even on x86-64 the
resulting tool fails to load libxml2.so.16 because it lacks the host
library search path.

Copy the host build directory after configure so make uses the original
tool and its matching headers.

Fixes:
https://autobuild.buildroot.org/results/21e884ff7ec90d2f8cec75915c1033df0f4299cb

Fixes: 05e306d8d333 ("package/asterisk: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/asterisk/asterisk.mk | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/package/asterisk/asterisk.mk b/package/asterisk/asterisk.mk
index bc086bcbb5..e3d8693e65 100644
--- a/package/asterisk/asterisk.mk
+++ b/package/asterisk/asterisk.mk
@@ -50,12 +50,13 @@ ASTERISK_DEPENDENCIES = \
 
 # Asterisk wants to run its menuselect tool (a highly tweaked derivative of
 # kconfig), but builds it using the target tools. So we build it in the host
-# variant (see below), and copy the full build tree of menuselect.
+# variant (see below). Copy it after configure, which can regenerate
+# menuselect/autoconfig.h and trigger a rebuild with the target tools.
 define ASTERISK_COPY_MENUSELECT
 	rm -rf $(@D)/menuselect
 	cp -a $(HOST_ASTERISK_DIR)/menuselect $(@D)/menuselect
 endef
-ASTERISK_PRE_CONFIGURE_HOOKS += ASTERISK_COPY_MENUSELECT
+ASTERISK_POST_CONFIGURE_HOOKS += ASTERISK_COPY_MENUSELECT
 
 ASTERISK_CONF_OPTS = \
 	--disable-xmldoc \
@@ -333,7 +334,7 @@ HOST_ASTERISK_MAKE_ENV = $(HOST_CONFIGURE_OPTS)
 # Even though menuselect is an autotools package, it is not an automake
 # package and does not have an 'install' rule, as asterisk does expect
 # it to be in a sub-directory of its source tree. We do so by copying
-# the full menuselect build tree as a pre-configure hook in the target
+# the full menuselect build tree as a post-configure hook in the target
 # variant.
 # However, the sanity checks on host packages are not run on menuselect.
 # But we still want to catch that menuselect has the proper rpath set,
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
