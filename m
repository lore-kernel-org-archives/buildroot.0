Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AEA606A337
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AY5j4UVe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RT/91U6r
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8F2080E65;
	Tue, 22 Dec 2026 17:46:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tmFWcEZ4gwGF; Tue, 22 Dec 2026 17:46:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E331880E40
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961574;
	b=rcC9751OMU6fnJ5hb+aLswNx3EdN2YgWxbPk7JDm92N6MwJ+z/fqdcAEb2rgurxeaxXK
	 GUda9HdlgUplWKzj+EjtS/FqhVFe2fbi8ru5YCRnuE0hsK2UmcQKCHO7lraFvfDKJKqIQ
	 gmbnWSAw5F1GK/2QpNz/UGaGy3xZHRkcyu71FkQtnoXWmQt4fwD6wGIV7+5z24p637Haf
	 tyDyCp2xKRy/2P9TK1+pxOeIObqTRFtWusPmiFXwN2jySo5z1jTdCKHj5Wt8uLOTWglVa
	 ou5YpQ+t53j2QJ2fcfwJkbJvEXIVIVtVUd/4ig0YhzC85NmyVDBwurmxCL2sZ6Wm25g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=M3vvq0fC23wkZfIbgD6l5C1cVk8qM6DktVmAyuL8aN0=;
	b=A8yygA2N10twSvXXxpOBxviBbhDlpY84RNGnt/NvB5Lf9i+YPZrpAqWzSONTsWkP/XTG
	 +AEL5s0T2O8M7pW8g41zLQ6bXRorkEvzxph9lmwi/GJamtFNPmJrG/v3kKC2qVjNoIt+L
	 Xw5TyVK8HK1q/GUMq/oWZH8rH5X/ArmwZceR9k8aDDAY5RB29pjBolAJsVvmiUT7ivAPo
	 w41G3Mh2lBEHdJoZvn5hDs8odx4Rl99VAPOLd1TTuOvmYGoi6r70XBTczIAiHO7aDSekU
	 b9to4Wu1eo6wZCl+CJE3cCX25Rk/xKxd2OQLxBsEH/ig0VtJju6R/PIp+0DJtEn10QA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961574;
	bh=M3vvq0fC23wkZfIbgD6l5C1cVk8qM6DktVmAyuL8aN0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AY5j4UVe807j4kwR1YyJ4kkvJrKsmTAj2lEC0mwE9i8RHNKb3jeW/KU37lcVzo8gy
	 0rh5FIlTytzOPC+PBlbMS0EumOBjxU+AERuzytCgwZBn0k3BC2q3qkQADxnOwVYpqC
	 merYMdfSM0lACZTTHnxy//XqnfTXFbVg1QgjBzLq+4CHzKR6q82bkvM06uO6lx43sZ
	 /92As/cfWnj5Yp5fM3QlhMKWwESfyI33H6b2oCBo0m/EKtWyuFmId1zXsJcs2kF9TN
	 m0Hw3S72xf1M58yVxVKIw9jU6ThbSFxjLLtcjinr9P+lgh3yXpdh3T424HFZ7iv8Ch
	 kUSwdLT6faU9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E331880E40;
	Tue, 22 Dec 2026 17:46:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 36DF8105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1CB1440661
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Io2P15RhXBKc for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E86CF4065C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RT/91U6r
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E86CF4065C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:08 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3w8xQInyW4Wdg3w8xeFiP; Tue, 22 Dec 2026 18:46:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961568; bh=5RG+DNhngf7SQF3Y7002HHIADD4FzyL0EKg8GCzd8+E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=RT/91U6rnwgO0IzSjpROxWGXXvFmpk861hWIjyiUavSOW9ph3wD11cOfHK7MhCA1m
 XrGieG1UEkc9pZpgs7+0zaXnj3Sa6kxwAxOHNTnhS98NhMxIo0QVUmc9nP8iV8Z+Rq
 NGxFv2hrvgnVf8sFedKcp34V1xrxAVqEV4lkG1nG5ajvERw72Bhud2LaosMi5BfGA7
 SIbq0h7yYKtH+bIPmqsihNSw/gIw1L9zaPHvD6LnYjzI6SFSoV+RV+NKcUAfDkLUbq
 7aZHRsOxAxlMv4dEfW1HgOTFgrzlu7GR5cPKgiHmuRBNjn/f4wUvecknuZ5gX07y3u
 /amoIuj45fTrA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:08 +0100
Message-ID: <179796149676.934420.3821063162233232125@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105112740.86502-1-yegorslists@googlemail.com>
References: <20261105112740.86502-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKrVP1be6ppfJsqDvGp0o60N0gyfmKMU+4NbCY/+XengCgi3pgjCJjuYGKlMORewTl8adaINGaI34wDcGiabglxAawwDHxnEc1oe1FF9xtvmDFoAB1bl
 RLRJCFdJ+uZB55Tu/LwiBclVolAclH842HyX0RSofeAU1W8ZQtfinQ/aJee9HzZmH4kP2a3FrbBXydpxWVbMyxSPcNqhDBKinJ+AcrpPv8nDYQgwKkC7wA+k
 Q8xrps76lTu1DkVmYjA+0vJwfnaaJz7SddrApzMxJRkRr70JNfo5S+i4FCSavfpW0cy0kobO5AToykq2qu2nRw==
Subject: Re: [Buildroot] [PATCH] package/file: update Upstream: tags of the
 seccomp patches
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +Upstream: https://mailman.astron.com/pipermail/file/2026-November/001737.html

This points to the pread64 fix for musl.

> +Upstream: https://mailman.astron.com/pipermail/file/2026-November/001736.html

This links to the fix for kernel headers older than 5.9. I checked that
both patch payloads are unchanged and file-patch still succeeds.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
