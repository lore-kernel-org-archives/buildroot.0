Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1E2606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VWjuidMM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1547606A3;
	Tue, 29 Dec 2026 10:08:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RrUjQ4V8jpxR; Tue, 29 Dec 2026 10:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C7C3A605CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798538935;
	b=UiXMPYmc8xgRw2xMCtoctAxVneRu9zNbPVf/GLkJ7qAYjsOo050aWwxHAdDZo0x6oUdc
	 kOSm0kFeuYmPDv4zJTnxJkqc0tqZY7WRGAifhDlvpK0t+qQZZcv0ng9GIvkXyW4QTBk8T
	 RE0A6s9hS4QThWvE2LUL5gFV3tIK/dfQliaLknMzkiH6cLocnfHivduA90jPpiXLyryAR
	 yfaQwFMFPmQuvfKvfuS7BqpIU4Q/4fsRijRaSZ8wPgvBvP6FpGj1eUa+rsw7fxXHNsVUz
	 63W+dPmOu5FP3IZXxSFY+vQUX7tb5TPtULLbRItQ9QDHyO2diPpPyDpJvelbuQcO+uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798538935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ia/sMIhDDS4m34XNH/t2cump3TlYLiG104QjO0AJ2Ws=;
	b=Os39o5jRBPQDxTay6AASa9rESk2JfMC6QcPqAW6LqTIsgTrpaNGZgdk8Bbcsc7YeOHqz
	 gyoiC7aHnq9AOwNSNWtheu/HaS3tyfLP4zWiHVvFkR+bJZEBOOgvFtnYkoqCSy+xa8Lhq
	 mxsH3agezhIisEW8zlZOroIBq7+mITb0dJq+d0DnikBjMCzoU5taiVvabQV5ybDVZ4Zmp
	 0p0v6C5mpZAEwKTh9zVSL2nerZBqDpNYOqcg6QSsgZsrCVbn6aa8bpPk7voVt3nQyO+eN
	 KB8z3Vin0fl7TSRpZK/54d8/Mnt7Fi82inW1RiABQp5VxKaVGLrLTpRijAu9zpkDj3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798538935;
	bh=ia/sMIhDDS4m34XNH/t2cump3TlYLiG104QjO0AJ2Ws=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=VWjuidMM0x6XVx8A08qMHspvvDnNsNjHPuezV2V0F18BwY5M2bVJFE30IL4y7GF+u
	 570eenZUlKN9wHq3yRl3KnQDwxGbDI1hqqaDH+gxlfZFTtp1QlZe2WosjkL446J1gH
	 W5L8jMXWHl8W4hSVrsQOWevDJeoEWADVRQHJjq+OH0PtoFyKVllWtGsvC9NhgDvczp
	 btAkEeXIye3Si9ImL1oUcZXZ2yT+POwcrb9uO/mA//nTtlUc91yeh5oE3K806BqaBi
	 HIcVIUmm74nQ+V5FoDTVYP0zcsbB1Sga/AMkuswjyMjX/eYkeYza2zrWzCMcpge1cz
	 wfVU01o7+s0IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7C3A605CE;
	Tue, 29 Dec 2026 10:08:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE2CE1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:08:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C491D605CE
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:08:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h2Sl-5_Gi2Gk for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8C88F605C7
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8C88F605C7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:08:52 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6da6da36764so3221932a12.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:08:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798538930; x=1799143730;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H3LL+Za8449cyMCiYcIe83P6/b7YEWSkaHD/2aWBing=;
 b=vyrq1OYTdhJ8qICqaFNWFpeI/KWFx8orFbCXLMEy8wYvTOsBnGNLGgU5KYEBRtDNN+
 T+EwK9/pznN+LGwlnf7Yw23YsdlAhg/KQv6uqZ/8bldPUBZwyPZ0OecdjmQDpSdwmKhk
 DZ3aet/uRDsc0R+hnwJi6x2y4S6L0+JAiTc20xMIvGmqwqs2P2gq7nX24udf9xc5hDez
 1PrNIJRlEiaKjvvxYTfL4krnzjUfxUmKg3i+WBUkbWEnK3xMDnk8RRjyuZwLZrpZ6KYE
 ow/FjOloCy5ZA/jtxZDPW+wxKnTgwDe28XuOq41KUNYAgJl9B/7RwbEuho++Q3z9jKsU
 TJ2Q==
X-Gm-Message-State: AB4q+uFUTl2FMELw5vlMRaHRI6+E+gw1V/9ajApHRJ2Arv2itEqjzJpq
 JXbTqoLuXXjqwGwxBmbwesgIkXt4MNzj3ycysNKKPXziz0gyEv8sq9BE+wCH5w==
X-Gm-Gg: AZFdTZe5RKe3qhlCBzUO2SES0m9Bd6yXT/nDo/L4gtDHDNr2g7IXe/0vI1/tlEOEZMN
 TL4DspWtjPVQpzGVj6sk371rly5uc4sFCAzB/+qkLvHCzIxxWTVOfEbG7zxj0uxR9u0H2GmCBy/
 XD7jd/UxS/RGh5DG6MyGe8WzLcSzVUMRcsIjxtRXxsR/KRyySUUb3EZfO91iMCgKpXhxRiZ53ap
 bKQ3NtJ3SwxLqO/vt0SuF9DTJoFANRnlGDMk+dAqv/QGjIR5Z6JJyLis8pfK3D1kg1TJP+H5V+e
 NtAF5dtCMZqT3GuO/rrV3o82nr4HdXUy79rIXjhnyETmJfSMvpNV3ErhN1elJs/v0WMh7z3VVZQ
 KfNhoHEU8n9J+yWwLyjA1pWl6X4AMK1kZB8kDiKmqH/oN/aNwz3Ux4a1GMPOQDldA75K/2baQWN
 3mjHyyE7pfioygeGB1egi0qv2JGGciG+2vYcEdnm92alxRU1xWhGm9aXI4dUr7JZFDUIBUrr167
 VfDZD/zSuS1IcZVetMWBsdpqxTlhG5XWgco4OIxZmRv3Fb+Sz55o05ux0P0CT0Uck1vTqsdlJQu
 Naz97PSu0Lplw9r4MHd5Pur22Ag8noSNXJKSlkMUZbWUeOButm7qULJGOQCOO7wXtgcoV7Od2EO
 8HdrNWyRivyjrZgGpM/5kxnUcIuKqxg==
X-Received: by 2002:a05:6402:234f:b0:6c0:88dc:ff72 with SMTP id
 4fb4d7f45d1cf-6d2fff8efc1mr11828774a12.26.1798538929926; 
 Tue, 29 Dec 2026 02:08:49 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d2bf3afd00sm6957534a12.4.2026.12.29.02.08.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 02:08:49 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 11:08:48 +0100
Message-Id: <20261229100848.3613499-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: update the yyjson patch
 Upstream tag
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Jun Yan <jerrysteve1101@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patch was merged into yyjson unchanged, so point to the commit
instead of the pull request.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 .../0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch b/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch
index 4959623eb6..c39c5e1565 100644
--- a/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch
+++ b/package/fastfetch/0001-Set-ptr_next_token-outputs-on-invalid-escapes.patch
@@ -14,7 +14,7 @@ as fastfetch, which bundles yyjson. Set both outputs to 0 on the error
 path too.
 
 [Yegor: applied to the yyjson copy bundled in fastfetch]
-Upstream: https://github.com/ibireme/yyjson/pull/359
+Upstream: https://github.com/ibireme/yyjson/commit/8bde2f1fb65d3934eb5b77aacc8ec8cbfbacc98d
 Assisted-by: Claude:claude-opus-5-5
 Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
 ---
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
