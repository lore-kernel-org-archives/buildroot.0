Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD415606A683
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HP1Pv0VK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KJcR9S+n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBD8F60765;
	Wed, 30 Dec 2026 12:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9RPVpsAjqZ5r; Wed, 30 Dec 2026 12:49:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 574326084E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634970;
	b=TZbrNRptT2BDbFDfrYUhS8l5GAB7RzqruPfvk8hZV2zKljZE84ksgnIHpoy7/PbcYqGi
	 eH5cfhJqM2e2f25e1YpusldSw0slVOILaMmHn4hXCzpSHL4TmzALSsHPLo8bkAe72/Ekn
	 DCgrAUlY5nLIzIPStOyWwXYTvVe5dY+KkEOUoy09QmTuea1s6E+G79RYaQHNvnjUp/g63
	 usnQuZ736W2buNXYqsnoYlYq0HrEtR70fOV6K3jjBN/lbb3sH+MEEyTQfsFMYoGAeqnsZ
	 tkJAEhqnCh6rsUF1ExDB5y/CTQ/9aw/NAIiTKA7iwrhTgCTulY6h4ux1zTv4yn/fGUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/SsIAxer8MAeY5OmgULZbI9SIPtWO9qqvSDTRglPSK0=;
	b=AMmr+cW/lnG3HjLSSJtf+SYstuescKn3AgWEWn6QlYS1oasIpouOfG9LuNaK+Vtb0c94
	 QMRLZaQ0QW0mg1onOrm41ZtxewgFe8u5f2NAxjvajZ06Ox87P+DdWPLxTnIbzJbr7dwsn
	 uZt8JlGDamCQGoIQlhn27isTE+p2NSTgzmX/Vpt5PkkRE9EsftK+37uqoms2HIrJOKC93
	 2PMhl0cjFL72Bx4S0oRMqLsR+Vo0600joyY3vNTeL8ZtuK4MFduUQm0A9DwcU8oJmoAiv
	 2+Iwl06bV2K9Za/y9WiKLZFnhYvYJAOh6itZgJY8rkxVwPC95xTvZP13YfahCFZe9nA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634970;
	bh=/SsIAxer8MAeY5OmgULZbI9SIPtWO9qqvSDTRglPSK0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HP1Pv0VKLuphHiq23fK/K2zXc0UZGMv5Xa2SXpA2hEIPQ9qgnt5adngTfqPhMHDPE
	 xmhWBItvJRTHdwB1g7JNSWWtT6LtMI8SVY7jS4BGmbtsVIF/4X2L7h1do97mGEL6YY
	 i/TQdlrECx4oU2yigzsH4zL2scrvJbPGWvNczCY/qV8mYcNVHCDf9T2EOInhknKU4j
	 9jyFC6kRRBd7P5zbky022CsMbxpMKoZ/+gGbV7vOsuBcRrIFl7uk7cq4jPBsPx+n/Z
	 NXMD+t331pZSwzcxeIPt9ERFQcegjr1Ee1W/eS3vtQvDwWLRS8Ey9cSZTa0pWl+OQZ
	 Er+YJjtcp/dRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 574326084E;
	Wed, 30 Dec 2026 12:49:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2246F1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 06EFE4015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iRke0q5tYlE4 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E13D4400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=KJcR9S+n
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E13D4400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:26 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so3391665f8f.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634965; x=1799239765;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SBwbXTRtJ6qSHwtLHjEcYoHi9Ytk8kvOKLmj3YPW6i0=;
 b=KJcR9S+nyNW7L6RuiMqjmU+vXADUqjYrKyLoq8SOdeRwE3ti9PMQZPDOxEFErWjzG4
 LBV1pgI37wTICMl8zLomclcpIXtbpavSubchO+c7mBFyswv/nwxGE9KmIZM1o7cTv9oK
 VFBv16BeT+aA9afA3Py9gbcSPNG1OUzPUyX+s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634965; x=1799239765;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SBwbXTRtJ6qSHwtLHjEcYoHi9Ytk8kvOKLmj3YPW6i0=;
 b=WfY8w/A5owhGp/IQ+L7TaM5cgh462GIMDdoqsRenodlAJ5gmz0Kan4o5wuVn6mCTRZ
 5+6MICdQBOlDrESrxR3TkQ7P1yYrL/CV2VQk6lPgcqyH8CkP5pPFvnlIbX//DPs0f+zp
 xYBDPIdkSi1I9XFJWiVXdj3O6s1bPTEGYUZCC+X8qNgpQi2pRFVKRs38xat90Rj0pFd6
 B6UQ91+zzZxPaCtxhTMqDBNgPNkyW8zSZ+2N7pHNd2t9VP6lgo62vW2+MIuyNweTzP3v
 OQZ96OVjUs3O+bwnwVzPmaSdvxy9x7ZdtHpiPJuaHnryt25WLCWcq18g7HGIOLE5HrRo
 7QOg==
X-Gm-Message-State: AB4q+uGf7O+ierqBsLrvBxZ08E362xa2XgK0VuN4Ls/hmQCluR/jkeAu
 OhsqWwUNo7lWFH/jXMFuT8PsX3O3U04kQsxmMAzIqGhss0SN32NFrxxErxqvQ6wJ0O3owrQYPWg
 gXiaFleg=
X-Gm-Gg: AZFdTZfi6Pyq0bsEJHlSqTPG009JW3WbISC2imp+LmkTnA6QmFgf4Gt7RyWhygBw1rY
 rDYO36lmlNLwM7RrBiB162ks+tecTAMacTe8i3DZP6PUn5wkofQsMJi4OFUp+/MwGrywEu2LvsJ
 qkG8RYk+B6oUbCdrVOSkqh0xNzRyaTah01eFUDEn+iXOx6MrLom/hADXFxlppYt6hOOiUTZpdUP
 nyz1ZDkdGMiwTlwssrjJO/ddjzRtIwlqltlMM+eXrfBs2TFYuEe+BjVwPaUv4usHUni9zkIY8yE
 6Y+MizEEd9kRSMXrg8Vviajue+PDgvCKK+F2XG2g1ksLCoSGaJTpg3XGg/m6jScsC/gEMgx+XBO
 9szZA9ag+AVc4m1V4ijoKSIMAsScvgMzt7Hu60pLoLqPPQJ82YpXe2VA/3eh4vKktG1Bm1uRT0L
 zZNdpHAdmmcD/qz8FZ1Q5sjfMkWog2FFml/wahvY/iCK/LtBU9VjtWB0EbBNQb8zvJadAJYvTqI
 7g5efw8llZES2vVKZzt7jRmXruo1Otkn/XBzkkMPA3g98SOg+OoBTirghsTCvSPKn2cImb4jZfD
 iBvD0cn+rA5n+QJZVyqyGQ/6gSWChmHbG9LFWjekqecIlt27fsTfE7/DQnt18tM3abicw7yKbbV
 DDlDChJ/y/+1EbyaFWIO2WoHj+1AK3dZBI16JXthOZIi/4UHsKXt9pCGk6AuR2ecD+Tg4zUti8Z
 M=
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id
 5b1f17b1804b1-4bf3cc1a675mr100395415e9.11.1798634964830; 
 Wed, 30 Dec 2026 04:49:24 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:24 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:20 +0100
Message-ID: <20261230124832.885341-23-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 22/29] support/scripts: add PPD external tree
 and override tests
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

Extend the external test mode with per-package-directory coverage:

- build an external tree with local-site packages under PPD, verify cache
  manifests, absence of absolute tree paths in hash logs and populated
  package PPDs
- move the external tree and build in a second output directory using the
  same PPD cache, checking stable hashes, restore-only hits and relocation
- enable OVERRIDE_SRCDIR under PPD and verify that the overridden package
  and its dependent bypass the cache on cold and warm builds while
  unrelated packages still hit the cache and excluded packages publish no
  manifests

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/sstate-cache-test.sh | 94 +++++++++++++++++++++++++++-
 1 file changed, 93 insertions(+), 1 deletion(-)

diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index cc843c9394..cbdbf7eb06 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -5,7 +5,7 @@
 #   sstate-cache-test.sh unit      Run fast unit tests (hash + manifest + capture)
 #   sstate-cache-test.sh smoke     Build the minimal test config cold/warm/cross-O
 #   sstate-cache-test.sh ppd       Test parallel builds with per-package directories
-#   sstate-cache-test.sh external  Test external trees, local site and overrides
+#   sstate-cache-test.sh external  Test external trees, local site, overrides and PPD
 #   sstate-cache-test.sh all       Run unit, smoke, ppd and external tests
 #
 # Environment:
@@ -1473,6 +1473,98 @@ EOF
     fi
     verify_cache_manifests "$ovcache" >/dev/null
     pass "override package and recursive dependents bypass cache; unrelated packages hit"
+
+    echo "-- PPD external tree cold build"
+    local ppddef="$tmp/defconfig-ext-ppd"
+    { cat "$def"; printf '\nBR2_PER_PACKAGE_DIRECTORIES=y\n'; } > "$ppddef"
+    local pextout="$tmp/out-ext-ppd-a"
+    local pextout2="$tmp/out-ext-ppd-b"
+    local pextcache="$tmp/cache-ext-ppd"
+    local ppd_moved="$tmp/tree-ppd-moved"
+    build_config "$pextout" "$tmp/ext-ppd-cold.log" "$pextcache" "$ppddef" "$moved"
+    grep -q '^BR2_PER_PACKAGE_DIRECTORIES=y$' "$pextout/.config" \
+        || fail "PPD was not enabled in external PPD build config"
+    grep -q '^BR2_SSTATE_CACHE=y$' "$pextout/.config" \
+        || fail "sstate-cache was not enabled in external PPD build config"
+    if grep -RFq "$tmp" "$pextcache/hashes"/*.log; then
+        fail "absolute external tree path leaked into PPD hash logs"
+    fi
+    verify_cache_manifests "$pextcache" >/dev/null
+    assert_eq "$(cat "$pextout/target/usr/share/ext-local/built.txt")" \
+        "$(printf 'payload v1\nsub data v1')" \
+        "external local-site package PPD build output is wrong"
+    assert_eq "$(cat "$pextout/target/usr/share/ext-app/app.txt")" "app v1" \
+        "external dependent package PPD build output is wrong"
+    [ -d "$pextout/per-package/ext-local/target" ] \
+        || fail "ext-local per-package target directory was not created"
+    [ -d "$pextout/per-package/ext-app/target" ] \
+        || fail "ext-app per-package target directory was not created"
+    pass "external tree packages built and cached under PPD"
+
+    echo "-- PPD external tree moved to a second output directory"
+    snapshot_hashes "$pextout" "$tmp/ext-ppd-hashes-before.txt"
+    mv "$pextout" "$pextout-retired"
+    mv "$moved" "$ppd_moved"
+    build_config "$pextout2" "$tmp/ext-ppd-cross.log" "$pextcache" \
+        "$ppddef" "$ppd_moved"
+    snapshot_hashes "$pextout2" "$tmp/ext-ppd-hashes-after.txt"
+    diff -u "$tmp/ext-ppd-hashes-before.txt" "$tmp/ext-ppd-hashes-after.txt" \
+        || fail "external tree hashes changed after moving tree/output under PPD"
+    assert_hits_were_restore_only "$tmp/ext-ppd-cross.log"
+    if grep -aq "WARNING: sstate relocation failed" "$tmp/ext-ppd-cross.log"; then
+        fail "external PPD cross-output build reported a relocation failure"
+    fi
+    assert_relocated "$pextout" "$pextout2"
+    assert_eq "$(cat "$pextout2/target/usr/share/ext-local/built.txt")" \
+        "$(printf 'payload v1\nsub data v1')" \
+        "external local-site package PPD cross-output output is wrong"
+    assert_eq "$(cat "$pextout2/target/usr/share/ext-app/app.txt")" "app v1" \
+        "external dependent package PPD cross-output output is wrong"
+    pass "moved external tree and cross-output build restored from cache under PPD"
+
+    echo "-- PPD OVERRIDE_SRCDIR package and dependents bypass cache"
+    local ovppdout="$tmp/out-ov-ppd"
+    local ovppdcache="$tmp/cache-ov-ppd"
+    make -s -C "$TOPDIR" O="$ovppdout" BR2_DEFCONFIG="$ppddef" \
+        BR2_EXTERNAL="$ppd_moved" defconfig > "$tmp/ov-ppd-def.log" 2>&1
+    grep -q '^BR2_PER_PACKAGE_DIRECTORIES=y$' "$ovppdout/.config" \
+        || fail "PPD was not enabled in external PPD override config"
+    printf 'EXT_LOCAL_OVERRIDE_SRCDIR = %s\n' "$ovsrc" > "$ovppdout/local.mk"
+    if ! BR2_SSTATE_CACHE_DIR="$ovppdcache" make -C "$TOPDIR" O="$ovppdout" \
+        BR2_EXTERNAL="$ppd_moved" -j"$JOBS" > "$tmp/ov-ppd-cold.log" 2>&1; then
+        tail -60 "$tmp/ov-ppd-cold.log" >&2
+        fail "PPD override cold build failed"
+    fi
+    if compgen -G "$ovppdcache/ext-local-*.manifest" >/dev/null || \
+       compgen -G "$ovppdcache/ext-app-*.manifest" >/dev/null; then
+        fail "PPD overridden package or dependent published a cache manifest"
+    fi
+    compgen -G "$ovppdout/build/ext-local*/.sstate-excluded" >/dev/null \
+        || fail "PPD overridden package lacks exclusion marker"
+    compgen -G "$ovppdout/build/ext-app*/.sstate-excluded" >/dev/null \
+        || fail "PPD dependent of overridden package lacks exclusion marker"
+    assert_eq "$(cat "$ovppdout/target/usr/share/ext-local/built.txt")" \
+        "$(printf 'override payload\noverride sub')" \
+        "PPD overridden package did not use override source"
+    verify_cache_manifests "$ovppdcache" >/dev/null
+
+    clean_and_build "$ovppdout" "$tmp/ov-ppd-warm.log" "$ovppdcache" "$ppd_moved"
+    grep -aq ">>> busybox .* sstate cache hit" "$tmp/ov-ppd-warm.log" \
+        || fail "PPD unrelated package did not hit cache with override active"
+    grep -aq ">>> ext-local .* Building" "$tmp/ov-ppd-warm.log" \
+        || fail "PPD overridden package was not rebuilt"
+    grep -aq ">>> ext-app .* Building" "$tmp/ov-ppd-warm.log" \
+        || fail "PPD dependent of overridden package was not rebuilt"
+    if grep -aq ">>> ext-local .* sstate cache hit" "$tmp/ov-ppd-warm.log" || \
+       grep -aq ">>> ext-app .* sstate cache hit" "$tmp/ov-ppd-warm.log"; then
+        fail "PPD overridden package or dependent unexpectedly hit cache"
+    fi
+    if compgen -G "$ovppdcache/ext-local-*.manifest" >/dev/null || \
+       compgen -G "$ovppdcache/ext-app-*.manifest" >/dev/null; then
+        fail "PPD overridden package or dependent published a cache manifest"
+    fi
+    verify_cache_manifests "$ovppdcache" >/dev/null
+    pass "PPD override package and recursive dependents bypass cache; unrelated packages hit"
 }
 
 # ---------------------------------------------------------------------------
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
