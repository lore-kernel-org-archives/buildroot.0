Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061F6606A323
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 13:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SRkKuwun
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D353D40FD2;
	Thu, 17 Dec 2026 13:24:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4D87nkAp535x; Thu, 17 Dec 2026 13:24:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B27AD40E08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513874;
	b=oVhyTFllPfn5+fZn2yAGpY8U8Sem8uqlTqs7A2RBUXCrd/klqk2hFokSh8P0dyxrVWyO
	 FR1uoLN/0Pdim25DBr4by1tZXVeq9gRLEqy3QOzlXkJXSvMaj2X6c5sJpm/G1GQ7Jrq4b
	 1vwHBBqKqrLb7XIwfNJrVEH23gQfJXsOyjPKz/mqp2wl6oTyFoMYIBkcTaSAQOfmefYei
	 +oaK4PbaFHyL79/6oHTB9EDMfZ4iwh0dPqtNN9J/R/luZlEei0gXO34pjKOwJVLrd00Dd
	 7aH6/Z5Q9hQhq+MPvgh7hps3vTuKjNk/9OmQgSMhbP5o8+PPsDAHk/3wPmQ5Ym2Gtaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513874;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pphjwyd9Wx0H8XRiXENAP2JNQdgxmnPWvO433o4JK6A=;
	b=XGRDE6sKFEou8phdFFD3RGrTWIezvZRGhFPYPZvbCH7Xkj+M1Y3uYrHnYBa31hIFHmFL
	 e70Io5ty+TB41nELBJAYyPhDFo8vgKn46c8OaLzlxV3BgSVBLmSKs4ld/Ur26N578S6CZ
	 y2MnSmTlFj0UtRXihioOS3hSH1Z0V/My+aEycHWkMtV0dvDIWTEyrKZbTVriZ17HnHYQt
	 tV2Vywstba17Q7Tyqscp3FXDp4afCHnmN0qH7tGnXUv2uGdOFrTXoofbIjcAyktkbZ4wA
	 UWnDM2uupfaMFcyloeoLMmkG4r3jE676YQuSOOetXcTyw8kSUw32VbB+zzTf93GmBDA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797513874;
	bh=pphjwyd9Wx0H8XRiXENAP2JNQdgxmnPWvO433o4JK6A=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=SRkKuwune9ikSksiqAKHtK3U+n7TJaPrdMYNgYnYePckdJnCx+gXhWvuFIQ+57mxt
	 K9Wxp03E2jwxYVjeYq+ubiLZsI39/8CAyQO17upGbm3ry7noUFFI88K1biOayNvxit
	 X0DANkg6BfuB7EYPMHFq0HxA0mwQbcl46DBivAiEej6DtwXL9xqyz95vRj37cuVK06
	 S6rHi9euWjnpR4arhPwtGtl3q2BW1Cgg3/qvl3tc9+zXfxdwcij44ml3xBNGV/f7Kk
	 UsrKnOAeVWAVrJOSojncG7p9VXU59GuqIFB6gppR3FU5taBJ/IWpugPpHFY7gth73R
	 ge4nRuN2EWtcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B27AD40E08;
	Thu, 17 Dec 2026 13:24:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A7809D3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:24:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 98FA78216F
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:24:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sCdNjdzalf7L for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 13:24:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CFD781E7A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com
 [IPv6:2a00:1450:4864:20::52d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8CFD781E7A
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:24:31 +0000 (UTC)
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1e8so911750a12.3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 05:24:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513870; x=1798118670;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=REjydOkfud7Ul9VXa8TkBJlvPO566hhT7CiqBWmHavo=;
 b=CGI/hHC2o865bpwz52Y6pAnH8hcSVz8k7jH8IV40d/18NO1zKzI/t3sx1ivWBOrb0k
 5uyGNCTGslWpfKwm4AjZeiUErus6emUbWNH5lwJl1jqNiDSnLOI8F75n8zYN744ZRFKq
 HlCNi/s0FbHtBRNk6Kc9kC7SLXD7K+pH6TnIGeVzPJgvCpJen1MiLY5644MR2yb9jC03
 hyfmiT80SMLVEIaeMUo8c6W5m23dYLuqj8/zc7LHO8V74M+fRpO/j1hqv8u5Ymz5SW3s
 jx2OYNwsDOXcXBUpaKUU3enZMW3UOPoVlVo/zQvICtBUvaIn8ph0nf/07xJvAThGG5Fi
 Xinw==
X-Gm-Message-State: AB4q+uH7NyEd8V9m5e8os/6ph8+6Zc9ygMWupyLmR2SfBmQoZH/jTFR/
 LlHO4VN3Pg50Z3FZLkmVvJb00kqcpJbuih97dnQNK1GCIuaw1rHoZyqpN4x/Qg==
X-Gm-Gg: AZFdTZfGAjhLUE/ZCzMUWgKkLv0Lb7UHeQlF4+YLYJ4J9chR3Pl9wgV/8aXzqHZRsQ8
 ZQMPcQYk5HAF1JTQfd+46aaK5JoSm0ZcGCLO++xB/c5XhkYSvC9xnjdlcwgo9SVY1K107BHnOwp
 5EyVvQMXU/huYFz2BOcNjq5sc59GbDfOHycJpcz3WtcC9dsc4sCg712mZwNbeMQODZmn1xTkiv1
 gOpIcIOSpfxbN7tkapv8gAX7MXfubQbkD3HmCH1DAofdshS7dRSBVYsreNH8HTyBF2an+UBWwbP
 LHKghtEbqQGDn/Jqew3elr3ZW85ljy2c8nRrb4wt20MmbfFi0KLr6ioY6WvJDjl54Hh9sXr1Y5T
 y6a3nVoOp82tjrDa7zeUD4mVnxOxDwUhk0pagXrO5a42eqituppdnauy/opl+oRopEjwqiXJ6C7
 UZnpbAC67/F0CSbWjOrhLtlNRbJDMxo34QZCOXIt6ZVhRjZaioOjA8JRnAiR3PlxnCzZ1/EYpOx
 CEpaJyn67AFXH4ogNMgHdrvb6I5+E3Tstt+/DyLTN4E6LBetkKAf9CW0AqqamRwAtn3A7zB45/X
 kEfM6Zy1hrQXRPqutI75UJnVbY8bj2M9VbSpYXq8qXI+OPSgHxcVfVv7U321QEbn3lqouguHlfY
 7cVZGfI9baCc62hPXV50pYDxrFLmjzQ==
X-Received: by 2002:a05:6402:c542:b0:6ba:6ec7:abed with SMTP id
 4fb4d7f45d1cf-6cb35483337mr762509a12.27.1797513869717; 
 Thu, 17 Dec 2026 05:24:29 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b28675sm2811066a12.20.2026.12.17.05.24.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:24:29 -0800 (PST)
To: buildroot@buildroot.org
Date: Thu, 17 Dec 2026 14:24:28 +0100
Message-Id: <20261217132428.1593317-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/am335x-pru-package: update Upstream tag
 of pasm patch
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pasm ppCleanup() fix has been merged upstream, so point the
Upstream tag to the commit instead of the pull request.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 .../0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch b/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch
index 1f0f853882..c03445a263 100644
--- a/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch
+++ b/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch
@@ -16,7 +16,7 @@ the build fails:
 
 Drop the extra argument.
 
-Upstream: https://github.com/beagleboard/am335x_pru_package/pull/73
+Upstream: https://github.com/beagleboard/am335x_pru_package/commit/0b9177e0e41d5cebf6e59edfe0af945c29fcd031
 Assisted-by: Claude:claude-opus-5-5
 Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
 ---
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
