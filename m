Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31972606A322
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iXwpxvqJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Qk+oglRx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AEB060A3C;
	Fri, 25 Dec 2026 17:35:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mvss05_x4mMC; Fri, 25 Dec 2026 17:35:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 84D0D60A80
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220106;
	b=d4s+pZ8LRH2y2+1Nf6A+ISV01FQwxSyUeoPw8XQhevCscKKJvr8L3uG9jUTz5R3kcGgr
	 /ndLhGgWW5bi91bIP6eQO4E9GvwN4LO7f5xqcFNoj+SsqoaGjdl3mYpLjl+1C0Qo+Syeq
	 +UgqOqOQNu33QKO+pNnowChR7iPZfgHtwDw7gb8EfNWbp5J9nX02r+iIgPVUZWRcAkihk
	 GN/TMOqW0aA7Za29z5JGgBJJd2xL6rVNcQVkzUm2IN5HovyNLaBz/Dsy6mwXUpfabqOOT
	 m/uTqnx7J62fNOprmzmURvE1BckAfvyyrapH3X0YeYPMDS/Nl60FtiyfgxjTP5gUCUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=GysUsDcXY215BlRr7yHHK39rxw3zqLO6ZO5G6dfgfBU=;
	b=QSENTjeTCvEqXPVxWsWb//1SkdCymNxOiuZ0OIvA5QsiwRM6Jcfdvg+VaLWjhOP1Iyff
	 PDUFvpSEmRnv/eM3ZTVVB21FkXg1+ncHcjogW2QWN92fPTmVo6aw2fTw6h/qzR6fBEaRc
	 1FnU4sgj0hv9+nh7Vc3TdiPEGteu4JTgBTE7hWcSSR6ZCeAdcGuLww/2njPLClBOA7xZF
	 6e/FL1FN2obFCQKYoWVUXdC5dBS9y6jLhf2YNp2i0lkOHyhXjYw58rW4mYcvnGLyTdshD
	 Wg8Yd3Ti14Sm03NcQDsGkdUIRhjwsz99KoeKd8G4XCk5mUPrgCHoOqv1be06csGicnA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220106;
	bh=GysUsDcXY215BlRr7yHHK39rxw3zqLO6ZO5G6dfgfBU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iXwpxvqJENwaQpI/laBhieO0UievSEfJ8x9eH9TQn1gDDXCLqg/HRukmm1tbhNAvE
	 PlFuuoNG/PHe+8zXun8z+wY7c1BO73x7eLiz4lB7ayfMjjC8fpTPhH8Xc0mDBPGu+E
	 wNnsqIW72syaOOH21VeDcCaq2rIVYg3HUs/KnBJlBQ9V1EXuMd+Yw2sspDUX2I34Km
	 25a19UYaLl/4ZCCYCBZ/q4X/PBbrCQ9H3/lS3gSYl4+bctJr1/JIhT6vCXWBNiBB2U
	 3/NO1QaAquhGxtrg4bKmDRxET+6hSgd//jUH5PKLP4D+S8TH6WvcRvi71uOH6jpV0N
	 g6x9ATvWZw1Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84D0D60A80;
	Fri, 25 Dec 2026 17:35:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E3BA345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:35:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0E461406BE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:35:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZRaTWSbabFt for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D065640698
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Qk+oglRx
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D065640698
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:57 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so34260175e9.2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220096; x=1798824896;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gVCr0QInKgp5KcYdTIovpeVR1WpnOGeduw0DJdVqq+0=;
 b=Qk+oglRxhNIwxotPvqFRNrhWQ+uf7q3MXKN+DV35SKIoQ+2K0EPPqaNxlAMY1qPH61
 ud/srIw2t8wBhouVNlpKVDwK8pWIOcxvahIm2/B/+J2GiLMj5pA20x4OMpGKxwezY5O8
 3PmNfRSx98JVj5eYsLdCzme89UNyXu0Esh43I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220096; x=1798824896;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gVCr0QInKgp5KcYdTIovpeVR1WpnOGeduw0DJdVqq+0=;
 b=UMJCWI6kJDhz2QxPcNBphooLA1dumXHaERbqPU1gNFL+jz7jDzvOzCc4AF8t0O5kkr
 Xr1Z+usE+3U1zX3EeO4KReuADXmKSOD6IJIcheBaxF8kjDHppYH2dqubJOZapmCnkIhy
 ZSfgBYwDeCyGMnVaj2ayO1lgHFfiocIcq7u2B89HTLfPX2oUQZmKtNipxfzuJxpjk2U/
 1x5I2uXNiEbaYu+ctujmq1UGgD0CW6cNVN8rwS5HSPTmXsS3803Ka9Vtk8JwGth+Qcbp
 fzhsu7OE4lmVSQXRdy/kc/6pmM02vzkm3TFpDTT0MuWrec8nEz3Pa8DrlbADVyYnGSuX
 AWYg==
X-Gm-Message-State: AB4q+uFZcVpwwHtY02CXgAtF7931Ifq3mBOypJgXP616ANUHjfqnqq3u
 RRwfrxCP1FRA/nEqlobSLyHAYB/oeL8YL50QSu1zSxC4HrKIMJa97rQzBVCGPu45rUz4arRFBtq
 +shARtwA=
X-Gm-Gg: AZFdTZd6HEwH3EWvdD1v2FAgRG3VsJcDr53HBOSW6hOukc64xMCL21XntaEB0Y7LBDq
 ypQTz1PoOjxiKAMCT9VMHu7L6wAZA/JGTVEbWLgSsv2pQvs2SCL4T8i1bIOc2BYZcxmhGxmnDDk
 8YmTGx/OmryuJDFk6QqeESnZPxwaRmsum4E8V9WD/u8qMRHY7FM+7YrxzrEmccWAogIUYJr8egZ
 eEdttZeanHriBdAzbIvpXXZ6a2z9/ClTrSNoMDNQ4eQ1tZA+o/NRjsb6MESuUK5HpWuTPoBYbhn
 OyUJ4y5QJDHKBGnkYBSTxvlxBTodW5sodz42Zpx2WIwizWBuoVbQKFVMKgQpU3BNYAD2NUnLTUD
 b6u8+2T9lZXqCwiCqiWBBuWYii8rXgvVMufLDScmcQSJ247QbjD399+hJHpp3bZQt3PmT0sJMnT
 D3Q51bdQa2M6Fv8n7CdrbdsubXb8m2gpIaNsxHAC/gw6ywhljxWNWNu1JFYGAF4vHC76wjJpmkU
 XgfGD0Am6CO/3jx4WLpjqIZG4TkWGD9HPtF/DVWRillaqH1YxRDFIyDVGMksk1lISzVfbPqo9rr
 MQvzKKZ9K0vG7WkhnI0/PwQ4YUsL/f8QglZkYsEN4uTOjiq63aDv6su2Rt9pzh8KECw8EYIpftj
 yOFBoPJ7kp3v5Sz9piRp68LAVvy5wa251r80xA0TAPgmTpRocy3cDWzAFCx8eups4JIP0ffFU
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bdcf8cf2e5mr210201745e9.23.1798220096072; 
 Fri, 25 Dec 2026 09:34:56 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:55 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:34:07 +0100
Message-ID: <20261225173408.3993363-23-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 22/22] support/scripts: add PPD external tree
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
index 6ad90220bd..b190e24568 100755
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
@@ -1480,6 +1480,98 @@ EOF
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
