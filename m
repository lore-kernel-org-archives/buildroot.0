Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9D5606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MYVbnluW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=o3hw0C/7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B6E040545;
	Sun, 27 Dec 2026 14:08:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ObmdTja3LtkC; Sun, 27 Dec 2026 14:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C5D2740552
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380511;
	b=FBva+Qhra/1ULH6mwesmLQkgGp/PsI6vFijps81eHHeAfwWew0TPbRK0cultP9b/QZy6
	 Y/vOpFrVoYLyv9JCkGUrpcymB8EpxMBpta0KyFwglw/sxDfyK8N9ChgjsoKricmdBca6Q
	 m8X5lBhO0E2qTeW/tvgNyq3VFdf5R30Ju4B9ZzAOhs699unIFnj/cwya+j7VfQM0OyoZ8
	 gCcHVQE9GAEzMXb6lFgrxBhX9peR5Huw6NAhBvsdUgnYNEF2WdcTupB6WXjH3C4HLRsau
	 eObPbnXQZNvhX2jVSCMUk4LYWMBU9zZVLk6VoLnXryG/m20Yd2DauVthdn3O7EzQbhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380511;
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
	b=g+0Kbv5bbCYgCVKi7Q7yXBJM4NjBZrcMSs2+fzPj8pMvlI3NhcGsleVUjkmB3Zu4tXvo
	 WJycB2O2vEjZt4Vu7FDGyvazAeDAC0xlkGREsnA3BydYR2fg5RCk7NXzeBK3xig7rcWJi
	 QuQs4Iz4omYqrjYx9EWpKV+b0xym6+rVQyV83jo1C7TKaVwUEa7Fut6Aiu27DeMdUHkC7
	 aKHLEUTapaSaZwgHkRozkI+JQqQ3PfUTWbhHqIre+qLY6JUqyMEClztErm6qIGFjJru3H
	 IqCd5kBvkSUbXxckw4cxTW6YBu5cGtQ6KbzVXN1UTpTCxlSyzGLyhQJ52v2ZbsEJbPw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380511;
	bh=BFSJcMaCmO4al6Fh0nrBcuePu9vadrfv7nsvd2nuNUs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MYVbnluWuahRYWhWdKVph6RXpGuTRDKvmBn1FPCXVL7NW/HhkFxMJGOMQXwaNmgPA
	 J7Yp6Bh/xgDIGziyGcw6jWgJRksfeN8RryrAW09O0VttvgqabzUvR4wDqTrcF5hcI/
	 OdHgyHT66SD03WqdiZHNtVANPphR/k/5I+58hcHUUMFoT1rkXliD2kXIfJ9NhevkCv
	 1MFPpA1Ft5kr+7hb4Rm7vWjVYf8q/hz4XsjGBWWECl4F+pMxtY1fz4ZGxCYHV8onM+
	 0aPu+rlByPW979a17BuyFCsN6yqpGfrY4ZpysN9KW2CjkpdBXKFmGURUUOfyJXwmVE
	 R9MV2xBPjpAKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5D2740552;
	Sun, 27 Dec 2026 14:08:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 644FDA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 55A294009D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QWoZLVw3v_AO for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4E3984007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=o3hw0C/7
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4E3984007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:25 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso35897315e9.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380503; x=1798985303;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e5uPI7azG28YW7eRmSNsC1b2X8bfrLvKMzD8QtoAK4E=;
 b=o3hw0C/7KtfidXvP8xjRA+jlse6eBthlMlFTPgVgxsMfvl9k4GflX/XsmfJjSgm9nk
 qYT+8hJ+ZPYGAWa7eUDdEcT9n4S7oVh3ozmoUA+MCa8/hROk/s2W+HhRdus+8BHVkPGV
 T7SkVd0ZQ0uBrYUyZJSb9AGH7Xkr7ahd7nVHU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380503; x=1798985303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e5uPI7azG28YW7eRmSNsC1b2X8bfrLvKMzD8QtoAK4E=;
 b=tXOjN03jx6/aeSeGmmBQLJvZPJ3BX2+XOjg0LnOpRuwZlSUs+tNEQxWoRXXKgXnwq4
 iyKLP9G/CAgOS9n8esLIWAZA7S7mgXAsIFjsUVWDomVVhH7pSJpIc/vVrDp7Otf8Vorc
 BQ0/0AUdKoVIlik7Fx4NBBhSCTWcewO4rx6Nt/zw6pHtLLqgZzk3Ywu5cXnaKdBFSUWq
 HpCoY8dTWayMjmHLyjJv9OMt9DALjO/sJuqf/1wYVqSVDT3UbrrOvq+RakGZYfJLm+tO
 l4t41KSdV6KYVFBcy3MlmZCTfVEFhxet8qb+YhGpmaAEWrzUI91EAtLy9ZDDYKlTEeO2
 EO9Q==
X-Gm-Message-State: AB4q+uEJCjjLd1nj481cN9Tja+iZpxeT0yqtxcOTfFmHwGG+qs5Idi0Y
 2Nf56JB+dsMIQf3qIfxK/YzxZ/1kDiMg+ldtpXuavhWiHgkp6ycI/Ait0/n4WlkKpy0hqefgVNO
 3Km4Z5eE=
X-Gm-Gg: AZFdTZeH0VFBTCR9ZEq4VrWbyrG7rlpA21Oq9CMmKpImfDvnNwG00A0B4C00FFVrEY1
 y/Zthbqy3m6wXZ854wSYDdp/wZw/KpgGaMUl0P6ezZ330ERjnw4ASp2LYkPUfIbIbK5IjcUW1MN
 9MK5iXLE1/iSkXmrTML1zwBY9Px3PmgdeG54eHn3fOTfJ0Zp8JGFWduBcAOyVGiOhvvTLMnP+69
 +JYXqpPct5iupONtM4erQ3fSpjpti5A7TNEtbwkgiHotSEb61eJXIitHwXWZje/WjEM2FN4sr7s
 tzS5cOkdazugHrZorQhfhaExpYndF9phPGZ8g+Y5mUvrrXDk18NqzTz5l8mAwxxAmnFiq4fhJ5G
 seFBCDuXWYQOCSzqRoikoNxGolg/sXew6FC0btZGjk2iHbM/tv3CxufpeVQ2l5EzXVjtItAV+y5
 2JEp3SrUNtATVB/NxdCZfSQ185ScprwyFlPUv2J91KrMmRGlbpW9UriZGLqNrNDpSA8mUltuSgj
 T/NRyKKyNRDPD2vvYF9TzzMmzFJOZbSzPuleANhI/hAVNTLkH/S06b+N29OBA1OxHjzpRkvHcFa
 3ugknuqwWhGlwK3qzTJXApP5H5CRmC0ETPnzHTbN5mtqrR13/1Qc0Fj3977G8mJX03uod0R9ZVj
 ktroS1AYWDFUxl6mIJsMQu1cxzhMd2GsnuCRsakvhngtaZsKAE5QI9EPIwnHZUPG9GLz0dMVfM6
 8=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id
 5b1f17b1804b1-4bdcf8e49b7mr278690275e9.28.1798380503448; 
 Sun, 27 Dec 2026 06:08:23 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:22 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:38 +0100
Message-ID: <20261227140751.651369-13-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 12/24] sstate-relocate: avoid recursive path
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
