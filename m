Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFB5606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AdePxvuK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KJ7dESXq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D5B4405FB;
	Sun, 27 Dec 2026 14:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2yG3fYHAzLT4; Sun, 27 Dec 2026 14:09:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 715BD4054E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380532;
	b=jbod9BOuadDUNbprsFAD7BFqFMwWRI1PXCPCr3sKiBThfonR/q4l1mUaaXEOaAt+yEgt
	 jIG24t9qwMvOLq70GOYo9Xz97Kh+0hBlxgb9KIeYrFnsSMpyzFxP6vcr2jHJLZQAix6fX
	 OGarCf4bEl+Sa8rzVg2sD2Eqvtxb813BVBrr3l8SbBoN/1L1OmpwNWh693H8S5UiE3Ndy
	 TP6QsvCtu6QrWbjDa2+jSamnUO4MObUQ9XcrvbaW+6F8IL0QdYHKZTlavz8qaYIOZHlzE
	 RkelFG22hV2hSwiXKLOmRTxTJAjskiGy/MrvMiAVIinZpL0GlQsG3/pwiCbvZsDP0Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=e7az641/5trfevjVmeS3bWAR/84F+1HTY9xSAqzg7B0=;
	b=jHeec4pn1njrUyxxB1sTLDOsdrrz6Mal/iWZsQYNtuWI+Ccr+1ztvLcVQB2w9OfP8wIv
	 rvayfTnB1JpjnEWO8KMw/QBMC7J4A2JHWWJMKMf29OQ9DEqyDvimm2kfv8YtonpHn6qiK
	 lne5XyjLTctvQ0T3hoyB8p33LnWcnd0CQdGmZyo/L2Qx5KHXwMZyrsMan8KFuA/QsXiuU
	 RmbFGRNTKFIW0NhR+ZLWvrSM5r4/+2l6vWpHc+XdYQEI9KHXxtzO1u13CFVTStExZH6MY
	 PK80MNQqXCOyeMVDlHT9LPvQ0SyLKLQP9vg0u0eu69NpxpSvikRelFyEaM7ozc1mRPA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380532;
	bh=e7az641/5trfevjVmeS3bWAR/84F+1HTY9xSAqzg7B0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AdePxvuK68Ov7zEMnRgDUre4lGAdKTu7VVAZkubdAXssKmncHepd5DboHL8u7IhG1
	 33nlKaNJuC2WJcDQE0Q0C4/BP3NK8YBwJwjcW1yVMv9KBaMtVikrPh2LUCXICHBt+Z
	 oZC6a5rQU9yWdDEODqcFI541Cs88gHCGpXq2YCSH5ia8CZJBE1QbXfZhE28RqctGBW
	 Zy2Uoo2UH4UH3gsBk/LKtdvlaj2uw/RXmENRS5I7sjHEx2Sgi609TtiGXZ5arSmZNI
	 AZAHyYPfxxQ6ZJkU+s8sBnoC/dXiIOwZ+VvfAfo8zFMlpVKg7HHVH7mII+f1deq9eG
	 aHVEopKvVhkzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 715BD4054E;
	Sun, 27 Dec 2026 14:08:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 349FBBEC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 262B880863
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ud_jgVCeiEcD for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ED43380848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=KJ7dESXq
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED43380848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:48 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so30429195e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380527; x=1798985327;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CWqRySvflPib0x2ul8OFvBZNdNbCJqxYenhSfe16jRI=;
 b=KJ7dESXqC/MvkcZM5La5FmjiDOR3kmnwR47Cjyka9DFQCRo/3MCuCUSoHk8biqkxTD
 yvjXKvZTAUj/ADd10+mcq4WV7TtGesky5hQ2Uk3A9PQjLh7I0dY6JF7prSyB9uWoy0dL
 9BgDNy68SQlI/gsSw3Gyb6yLOrRXV19iZK1X4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380527; x=1798985327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CWqRySvflPib0x2ul8OFvBZNdNbCJqxYenhSfe16jRI=;
 b=MFUp2YUEfw1BW9vm/CpdArTFm0m3MDZSc7hUG637rvFOKMiE1HlBzY/o9duM392c46
 Vm5gNPYzNmwNxTLZm4hiHZXRDxC0ecjIoL6pY26uVeJueYj17H55QENC51L7B0mNnxyP
 wi5M5g2EwfijZr64cDD5wiMGtRg2NqO8G5b0otMexr+i9jGCnsRGAtUEtp8vRaE5vHHL
 rRC5r30vr7VWU26vOhqAioJMGIrgEEPjLlO75KSWz9P02EjgvMzYa3gjq1AvLr++/v42
 uwkLkTe7BW/DERd9AuTjhqTjE1z53sRVQdhMU7HX1QylXXN/L3cQ/A0bKaNnXqkNTAkB
 UMcQ==
X-Gm-Message-State: AB4q+uF0wAfIafKHxNS5ge3kL9E8lTzz1qD+2U9JcMgJ/0JWp08mpXCj
 yhjZyj/ahrBNMtZR/hj6J1BZqAwwybHusk/eyzHvnSCYaUySCHvQd/vWNSGP0rv6jxBMQPZvypP
 9eB8w5tQ=
X-Gm-Gg: AZFdTZdpFghSl0nKvWRwdSHqREj3PyV9uGjCbMVAcmF5p8pLKc3vTpfYbiTdCwyItaX
 NTYR8FEhzTt4MnBL2sMNbljy3VdqqHNqw/oibDWxcLmJAvNMLumfdOAykDeqGoo0WwM6xEeNwB3
 XAGt+0tfiR2Ls5GsWhmxi+2UpNsOe0cS0MkOjuayQRA53T/CzB5zZRRaF0dDdsL5qJF6TiARWkU
 XmgCYmY4ZIqtTtOtkTlu5cg6BxGDOUyl9wYuwRAa8YmOfDlVqw94iiVXmEiDjgF8wbIBl7/HWJT
 Owfl+p3fdaKVXGu4ZAOMCq4ys+s4aylky8yW6EMJ+EJZo++lBZiSzY6LkmdMYLAh5KMedaXq+im
 QqzjyraGHoJ1XjQlnuNAzp/rTlk3bAxDClnPtk4XNl9XGfNBeA8MS1YHy4Wcyu4TtHHKquIfz9y
 ar9AFEmcdxyDkQ5HWUsCs3BZLdli91jTPemjbmrIXtXMxxKXzv4y0wbTX7C6jR7fc6aOkZ94137
 rAQLNB0bhUsW6syvCE7nAb0QK0IoVQ6yGfjamszUAMG+JXxW4znKUBuLYC4bN3aqj4VKklE+Xzn
 3a6NZbk3KDYyN2dLismcFcGWf1+Ej5K5fs5Z2Fq4u9ZKkxOZorE6GHZZhWxQiEBbueEe6bHB0m1
 BIYBd8pD9JbYpR18zlG05cn62sQRLBLouN8ZK14l3vEmL2vIXkxgJ7SqG993xbCbN0+CouPMuRw
 W4
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id
 5b1f17b1804b1-4bdcf8ba224mr269803885e9.30.1798380527061; 
 Sun, 27 Dec 2026 06:08:47 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:46 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:48 +0100
Message-ID: <20261227140751.651369-23-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 22/24] support/scripts: add PPD external tree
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 4188912c03..af1729e554 100755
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
@@ -1491,6 +1491,98 @@ EOF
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
