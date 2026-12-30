Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19676606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GIvQRa86;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=d8HVg3EZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA44660879;
	Wed, 30 Dec 2026 12:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5L9SyICc1Lzc; Wed, 30 Dec 2026 12:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7516A6081D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634955;
	b=pWc/8mRopilLw72ohFlHl9NkHgjLMIIFmH1QBxCIj67rKUuPI3QMiDTBE5c4z5oPVh0w
	 vUmOMXNoKmYQuPJerrbmKfBRqiv/4Xa7JZbP/m2yM6KXClWdYidWxCWZITC0LvtJlqJbZ
	 zmiNlCy+f/sd7Sdwb2sb5LCKxYlaGHiWqMw/ucnnIFpC0YRuJ3/zahKDYZfQ6dvAhSPZl
	 KsWPMhHqGBTUXl6y8yZ+yH/WwaL1TeYC3tf/oq0tE0uzv1cg7kTqdZJ50g0q3MaY7TQ81
	 6eI40H40FKduhF+CQudM2WOA42b5u64kgbBD5WN8WzVEJ3KHJTeErR/T8fX9Ajch7RA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=BFSJcMaCmO4al6Fh0nrBcuePu9vadrfv7nsvd2nuNUs=;
	b=owWFB+xt4kDvN/mf5mF9qyztey2WbkmjKjjh2fbmBwZuLcbJlFk7lFp8oZq3tzmRsuRb
	 4zzokSAfXvnaaw3kub29cphcRKHJHksLZmKFE1/iK5cYoNK8sdZ49dtYbVKIfr56AbWMt
	 8Zvo0Vhcv6ejoM3aSi87oCGszl/2AnaMJ1SC4V2TRNINqHnDi7m843x4J4MXWlXbbu8mX
	 wxOdHV5KAh3yIik9Rz+v/XLUDmMlKx+7Gfh8sPZiqMYY5pOt8beI+PHSsU3tLk2PewfJu
	 tMtgpFkUTpgo1hG56NhHuJKoYMF4TqvVOstoRysrWOXF0ynRbaJrEL1azDZEXO0qq6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=d8HVg3EZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634955;
	bh=BFSJcMaCmO4al6Fh0nrBcuePu9vadrfv7nsvd2nuNUs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GIvQRa86daXrNLR/+2cxxZnNKn2P4nf59EbHlj15PA51P7l5Tng565n2fFcinqMLr
	 uFGAveSm5iagSofnGa7iMuRpxoaGQaZ9Ju2cHvRNa/zd6oCLIF5/KxKlO5vfNakVP5
	 2Q75w+W/JVvsqrY/8XJJI2xn8WEW83X6idj8+F4W60mLG6r8tAe6LePdklNx/EGbXn
	 7A/uexKon+9wSFlPGhdbn9cLd1GBMfMbxctzhP56XcgkjApZPGJ8HmB9Amu0tnKdE/
	 ecKXpU5kE/wOpo35dzVuCqGz2j/9EgqgV0H5Jeww9vnUweG3TEn7EYqsZxHvBXa2eb
	 vhwXTaXJK0Crg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7516A6081D;
	Wed, 30 Dec 2026 12:49:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3643891C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 24277607ED
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qo8xecRRqGtw for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 36B706079F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=d8HVg3EZ
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 36B706079F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:05 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso59000765e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634944; x=1799239744;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e5uPI7azG28YW7eRmSNsC1b2X8bfrLvKMzD8QtoAK4E=;
 b=d8HVg3EZYB7yvykRT3J938id7PTcXk8T4ZWoow3vjDy1BpgQ22jmnKS193c3Dwglmx
 dr8HjrE/VVbiygYYZuy3RO3H2rm9zyJQWCHJZf7wRLsxNIEhAentFkZbQD+aNIiWuDwu
 gUoS/3PpXp4NDsYEclxY+RfNE8GTNPMtNIdGA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634944; x=1799239744;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e5uPI7azG28YW7eRmSNsC1b2X8bfrLvKMzD8QtoAK4E=;
 b=PCj59npTSgwDj+RhDLEIsz0hQTcRmi+GT8dcckjfnjp3noQa8YOAKlaXnH3bXxpvIJ
 0mfQutmR5dw7ZIfJ0pjY7hmRCCxCwfJPLDvR2UhD8v1NWFUcSIuP4ZUIWTuSOI88IWnR
 Eq47ta9r9Vb769mHPa3g36uRFVx/LL8kZ03jtV9tQYbcGJc3o4daDuWBdBpzVIAKOrc+
 lNWpwlS8Gib/gt7gFuIYhZkwttGXULCY7Xb8u2E8fHoqwSYCRPI/elW8EOdjc2gnkWR1
 3vC98I7KkrJ+XuZSiYfKbwi8hA9ojCqEpwNs0OSjbNwb8bfyFoUhgOom9KSybchoUMNN
 Nr7A==
X-Gm-Message-State: AB4q+uHLhCLlmp0xoCzCben+paNodJfq3KKqmts39AO9rpNIgxr/FPeA
 8A0FXfiim6bA3xa2jI6xpmVaoOND3oJnddORtIxabOKBiPQ7/4NtAfoAT+2cpEn0a+WFfypZqZG
 6ptL8avo=
X-Gm-Gg: AZFdTZcCUt7g8QaQ1PDEeYgDqmyUl4B9M2+W0WwIkBTLWujGipeg5Zbei69AlBgCdo+
 5i+8IeBdBKoUXEFHlGXuCKjH4uIvp8W8vaJGh6yUA0prM7FmbF3GCfOBOSbxkm3a2THLHjh8oAG
 ecRUdwhvAyLgZ2PKkaJz48hg03ZBWX0nZ+tQE7Z9pmx4c/Otw99f0vCYjMLsFk7KcBdurj8xiCB
 PDsRdDA1Q9NAdFABm1WCeHOnT6zc0gW9LKmXeRmSkEZxEr32FYkBKFnHOUl+rCJhGJHA9kRVjGU
 74+HfXg8O8R8WcjhZ4wNvovFvv0XZXrS0gNidvtZM813dWITLN/nmbcBde47LxACWTaIsGYCbjp
 aj4c1upYC0oYS5j736XQ328+a75yeekQX96i7SWklGlBpjU+WzNvrtP1GwUTPsC8hU87SIMpgoi
 YL0+0fV6jjaoE/6mqfPwzkVOJrMLFVrm5rMadqZxENImimTyjWYhBVhXvQBSkQz+YFivE6FIInI
 M/UURAI4DfU5GBhm/jVxb+v77hK/mDz76V6OG8bIge1MPPMOwLXwlNuiZJRG7hOPgzQdzRLpDfw
 /5cUQNDufBrlccfaJehYyUKVOxPwFhcNhYn1g7kMXbrb04EB3n/NBlsGoRVpDNHuj9XZUcIzmnt
 xo0NOOX/aax6nA2izCJ2nU9MR+SA8+m2aJSBGI5K59nkOJYrQg9M2bkNDgoHPHBg1QH1SN8QNdJ
 LX
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id
 5b1f17b1804b1-4bdcf8ab6c0mr441987685e9.13.1798634943786; 
 Wed, 30 Dec 2026 04:49:03 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:03 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:10 +0100
Message-ID: <20261230124832.885341-13-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 12/29] sstate-relocate: avoid recursive path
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
index 01367b5c71..96b939c237 100755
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
@@ -136,11 +149,17 @@ escape_sed() {
 }
 
 declare -a SED_ARGS=()
+declare -a RELOC_PLACEHOLDERS=()
 declare -a OLD_PATH_GREP_ARGS=()
 for i in "${!SORTED_OLD[@]}"; do
-    SED_ARGS+=(-e "s|$(escape_sed "${SORTED_OLD[$i]}")|$(escape_sed "${SORTED_NEW[$i]}")|g")
+    placeholder="__SSTATE_RELOC_PH_${i}_${BASHPID}__"
+    RELOC_PLACEHOLDERS+=("$placeholder")
+    SED_ARGS+=(-e "s|$(escape_sed "${SORTED_OLD[$i]}")|${placeholder}|g")
     OLD_PATH_GREP_ARGS+=(-e "${SORTED_OLD[$i]}")
 done
+for i in "${!SORTED_OLD[@]}"; do
+    SED_ARGS+=(-e "s|${RELOC_PLACEHOLDERS[$i]}|$(escape_sed "${SORTED_NEW[$i]}")|g")
+done
 
 is_elf() {
     local magic
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
