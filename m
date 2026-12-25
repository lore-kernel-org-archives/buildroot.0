Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EC2606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XWcPo6ja;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XgPsPKB7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95C4680DA6;
	Fri, 25 Dec 2026 17:34:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7bp7HzNh5NWU; Fri, 25 Dec 2026 17:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 70B7B80EBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220086;
	b=XtwUMDE7V5ReqTMaozrx43Qx4CWs6LCzRBTR774QMZIp4muoOKPpQR4JlWAABPgRpJOy
	 +ihELfLfDU0HHi01SXtRLgC/oV3g7mHDPTQz8RPJrTamgetapmTSoc+oddcU3KCxteOH5
	 yy0tCkRp1hAOSQriRLywdGo1en8OT0tLUeM5VJW+ho50I02z4BXUlnbFCXeLHeNMxM4MY
	 CZMNmfITNjjcGGvmjk3Qj5dJiR63DXLNJutQ+ymZiBEuAlGH/J/N9EtbG3MODu7n4qXVR
	 6W4867lXhGmRq4oHLMWFTXOn6DIgAV5RcYBxY1t8yWnqTLOEZmf81b4FukoUc11Xz1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=jJR8+m7RMBQkqdJSShSk8pqxEExHlaA+UcZs+WMWUPs=;
	b=sa7D8+yP+7yKARcnnA/GG6yeOII+1T52R8MYweD9pnEvKKO9FgAPonNAHYLFkjEFWd/k
	 Dzi4XgXbZJ4wXD/GSLtO5etPI7CKjPDfscloITRu3h3WmlYEVpiA0S7Q0L8fuQDXsmkAG
	 yNjyD4hkKf9dCzDQsbPWEgjUsiKXr1OIN3ZG9GoDH58nphsXm8rGTxTbv5qwti2WudRJ7
	 NthzuEvZ4h60p1zbWQRV3ul6snIQFAdMNZ0BNJmcwWIL7nGoN0K9PzrY6nbg61KnWK1eK
	 thqk1t2QCJfiYP/wXnd5qdetN18CGv//BpqUqJhdaOdTMGGg506Zni13Xrpm9l1SNtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220086;
	bh=jJR8+m7RMBQkqdJSShSk8pqxEExHlaA+UcZs+WMWUPs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XWcPo6jaWu++F/I5g30F5tdFHZ9wujDkZ95VEnuCIEgP9ybvrR8iX4MQ/w9KkTFbk
	 vnclrYCzzE+/NNhS5ejSI8LppGgZuOeEqkr9XPgMsALb8PRCSbqBfL8J02bMJih5WA
	 3u0nUmPE2pnhXwLm1EuCIxX+1/7aU0fNCuVMaPYVdaBE0Vog9JYeQZXmk5o8zLdQqP
	 4weKZlNjuuT2M69zHKcKe7XsenrUxaZYzC7TwxzgMohCMW9PR9grAaGoVIIGvznW8O
	 0bg5I7j1DF88N065s+Xfg+kGCOYpNmNhx/LewECdfTFZhv792/hpK5UkYdAoNLEh0a
	 z8/1hTI4DeKqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70B7B80EBA;
	Fri, 25 Dec 2026 17:34:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C983B345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ADD486064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qwwb37xiHhLY for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A05B660659
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=XgPsPKB7
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A05B660659
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:37 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so31189405e9.2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220075; x=1798824875;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f+uXiVM93/+6rxs1I5r3rBlo5B0mGqkEKDxWJKMjKqY=;
 b=XgPsPKB7Z3/oblLVTY4HlgVAReIDOB4PA7/NcazERz/+ejX0V17jg18aJnr4twXl8K
 DJB5S8FL4d8OuJquoDLFw/Z8JmazFk9IZnr2XjTC2tcdOEZuqIrB1ERopl+jdoIwbQUd
 OvHijSSxGCZif9Z+4M7O96D2RTaIOp930BuNo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220075; x=1798824875;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f+uXiVM93/+6rxs1I5r3rBlo5B0mGqkEKDxWJKMjKqY=;
 b=O5eWtS5UcykalCq8bTuCWhVZtsnRkBPPBTCm42Nkzwnq5e9xlXOdtvAq4s33ZHdtPH
 BIU7VMMeB5pmlJB/iwGJzWmCZKiuAsUPwcE02mt87US8+VmhxWvAkNDN2mER7843QEuk
 rtMdnqV7G79DbWoRP4a0zNHkjniAzO5RyXM6Km3UQ7Kyk205AYIMIE58rlBtPKw3U6ad
 HTyZnn8QwAxB86sEucyxmnAuDrcJIOq/r3OPrvLvPopF7qz6tqw96TaZRv3lJrBHj35o
 UKGrk6b209AX+DpqMBGRSpaADube2XEzIJFO5PVhDE9eblYS3/dyvsEZxHrlvK5PoxZ+
 C/Jg==
X-Gm-Message-State: AB4q+uHaN1yLdLL7Czq3Gb6hjClN52bjp1vcxclJU2GZ9LEF3u1YKv6z
 vIW2fhW9TGqi9B7UKBLkEwnEEEpuCzN72eVJ4ECgI1njJxvwDbHT928GnXhX6/3lZ61S5G+44Rb
 gKqD+cWI=
X-Gm-Gg: AZFdTZcl6P3eCHnrt8eaTYe3Q5wN42lBdQ/rTKroUSAb+k8eENkMt1ybNjGzvj/9Kwf
 As2ln/1AS+yy9wNeGymuUsrgOVXii/wG7ndrqfsdHIswAfebrF71KI2z8L+2ujv4czCMNVxz6Zy
 wAD7qgRK0aXr1+jpx9bEyBbWddnRi6kO3aa22NCxv4zgkGeQ7V3yhXeQwMFSFkOeP1VsskYtHH1
 lwGP/oMa8wnpxAZfXOmxM6HyxLvH4ZP9dtUA8AutHucO9qos/jkUFJktXHsFD52gzu4eUnMyvpg
 tD27y6EAiAgmVhyZONKx8B5EzXK4nVN3aa256d/PEiNBcFFnfTeJy02cEgvreQkBm/GkKxtTUJe
 iTjvxRtFwZDtGo6Yr5q0VUpOfawrp4p2Y1HTZC6d+KuIPkcSfYnsCib7E11YcyLSYQM1lGFyfgw
 SH4QxemTFWGvGvmyRMsTFwciA+nlBlzfgoXjpw02Sw6CWXRTVlP508ZkX08HXGADleIX+q6Otbk
 i3OroPyDAEiQ7yLpZ+zZ45SmiypRu6aFYJNa5aqzq2xWKt45uMQ+fUFIfPzCDwUAdvKi4uo2qCo
 vWJnD7EqwpbFgzBSqbzX0pfuPOkcjwKVI1QtiKL5f2wZTvXN0gN+VmsXsCFOMix3pmDBQfW4iSe
 2iek0UJbIIe1GgCP25LeiISEQGpytzEblyRRd34eZo4RdQlQgNHi2ir6F98UoAcYMTjOx8rLF
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bdcf85c8e6mr217413435e9.1.1798220075407; 
 Fri, 25 Dec 2026 09:34:35 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:34 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:57 +0100
Message-ID: <20261225173408.3993363-13-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 12/22] sstate-relocate: avoid recursive path
 replacement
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

replace_paths() applied each old->new mapping sequentially to the value
produced by the previous mapping. If a new output path contained an old
path as a prefix (for example old /tmp/out and new /tmp/out2), later
mappings rewrote the already-relocated path again, producing paths such
as /tmp/out22.

Process the original string from left to right against the sorted origin
mappings instead, so replacement text is never re-scanned. For text
files, use placeholders in two sed passes for the same reason.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/sstate-relocate.sh | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/support/scripts/sstate-relocate.sh b/support/scripts/sstate-relocate.sh
index 301aa64272..38143dc1fa 100755
--- a/support/scripts/sstate-relocate.sh
+++ b/support/scripts/sstate-relocate.sh
@@ -124,11 +124,24 @@ if [ ${#SORTED_OLD[@]} -eq 0 ]; then
 fi
 
 replace_paths() {
-    local value="$1" i
-    for i in "${!SORTED_OLD[@]}"; do
-        value="${value//"${SORTED_OLD[$i]}"/"${SORTED_NEW[$i]}"}"
+    local rest="$1" result="" i old matched
+    while [ -n "$rest" ]; do
+        matched=0
+        for i in "${!SORTED_OLD[@]}"; do
+            old="${SORTED_OLD[$i]}"
+            if [[ "$rest" == "$old"* ]]; then
+                result+="${SORTED_NEW[$i]}"
+                rest="${rest#"$old"}"
+                matched=1
+                break
+            fi
+        done
+        if [ "$matched" -eq 0 ]; then
+            result+="${rest:0:1}"
+            rest="${rest:1}"
+        fi
     done
-    printf '%s' "$value"
+    printf '%s' "$result"
 }
 
 escape_sed() {
@@ -136,8 +149,14 @@ escape_sed() {
 }
 
 declare -a SED_ARGS=()
+declare -a RELOC_PLACEHOLDERS=()
+for i in "${!SORTED_OLD[@]}"; do
+    placeholder="__SSTATE_RELOC_PH_${i}_${BASHPID}__"
+    RELOC_PLACEHOLDERS+=("$placeholder")
+    SED_ARGS+=(-e "s|$(escape_sed "${SORTED_OLD[$i]}")|${placeholder}|g")
+done
 for i in "${!SORTED_OLD[@]}"; do
-    SED_ARGS+=(-e "s|$(escape_sed "${SORTED_OLD[$i]}")|$(escape_sed "${SORTED_NEW[$i]}")|g")
+    SED_ARGS+=(-e "s|${RELOC_PLACEHOLDERS[$i]}|$(escape_sed "${SORTED_NEW[$i]}")|g")
 done
 
 is_elf() {
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
