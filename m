Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2BC606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DqSgIxXg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=k3SqyE+0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 774C480AF3;
	Mon, 28 Dec 2026 15:49:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqZ8t17HG23L; Mon, 28 Dec 2026 15:49:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 389D180AD0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472984;
	b=FnHUOFrniH/YAdGUZm0lR8BUiDbLd0vcbpwxUF3TkLRJxs6XclCH9JbAnOsg32uUkVD7
	 GLFstuIXL5LxKgjqC91qA+g4NZxJYy5zpbUQ9W6j0n1+on+aOeQjmEPuACzguTAHjsxnj
	 bk7t2U+H6BvUzYjBZyu7cNklslC6alXrg+dQF0N/uEhODoT7sOet6NaIghnH0NUZHRn2+
	 Zvd2ye0jlSB6w1DgVforo3xpbQ5wnK3ZRs62jPNJHUXDuP4joWMxPTizQeKeUseybhmGb
	 GE97nw6Jov7eWbJwSlHGe9LDiATzIVFjz19qfmnhFtIhGMOM8s8u+uVs6Tf4ligjOxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472984;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0cJ1eKcmcjAxpeaeY9sLWy/qW+uJITrCpVPVogKuz/4=;
	b=j1wjlY7DVCDbv9pnRp2B0eeNEYaRI/JILlXLSVZqWXrEf+QpiMajQm2Lramg6E6DBUSl
	 yP9QbzQFm47GqZi4duMtT9OIMfdQcGJPLC99CS0EiEBX6xR+v9Li56dJysd96HFlBGYfw
	 Sd/qanVc8qhJuRNR1i5LeOu0qFv6Qpm4N4opa0/mZIxM01i5nEjtC/z3sES1AH2gHpmUC
	 fAw298Fm0Fp9s3AFIzqWt1+LFMxu6Du5chXb4ake9kAtLiBRlu7klzH48bLE6TvXbxrQr
	 lPbJ/jKcPdttIMNXRlPiLWG7sgT/Cw9qThRBsvcm5vVfKFD6sKOF7tNthd85anY2Ihw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472984;
	bh=0cJ1eKcmcjAxpeaeY9sLWy/qW+uJITrCpVPVogKuz/4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DqSgIxXgaZ0z0+brNKUcIyu3ZvVdNcT347G+gmtWU7kMGdkUWsO2fEuLsQ6qsax8Y
	 Qh/8NSq0kAidS4Yl72O/1dh6NkREFQjI6rlcQhABRL906vPQH+DL3Pc0OPu9SXKXzR
	 a8aFfuGrb1wmgHYJIGKwPWw3EIysfju/yXWm3tH/VxrfALOXBUm4CuO8lc2v1rnQhg
	 Zt15ZvOpVi7mVl9A7pU4VYwqOCmPXYaz3y1uRK7mHqVsKC4vK8LcZvb8Fg2ZJ7y7zk
	 XZ0bBL5NbrWBLTwyalOSPVV+dj8jzBJ9LFn7OCcPmpKjPR1BBbgXSmr+I7Ab/4JMd+
	 T/mYLzft8TrCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 389D180AD0;
	Mon, 28 Dec 2026 15:49:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 099C52FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:49:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF47440142
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:49:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IrpJiy8IXtL2 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:49:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EDD4D40135
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=k3SqyE+0
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EDD4D40135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:49:39 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iCyfxL5AGFYYXiCyfxZg5Z; Mon, 28 Dec 2026 16:49:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798472977; bh=azyhNVAilpWMDCP5Q93M7NobqmvXN3TkHHN22vvJuEM=;
 h=From:To:Subject:Date:MIME-Version;
 b=k3SqyE+00uxEhdPi8OZBBDX/ctvQehnPaxuGI3jtF70dAbqwRyk3cuIkIUOsg7Nuq
 03db/I55N0ZlKTwWO8T0LzJ9BvS5UhyElouVLvVsETLOBkNkEuxmmsdSe48hzdi4yj
 HLeitnpto1A5gdTxSTwjbkEBJYI2cQqWi5Fcqegwx6sbHtCjgnZ7GVupOZWQdwLp8K
 V17rB2jBJ53+V8X5hmsn0G0U6p0gvLKM6iOjOk3JUgqzpPrgSxNOqObU4+wpvk6Rm3
 KZLocxtBC5ypxkS22nwqcbRneGAAEXCWpfXoCStWUnOPkk2RbfyM65iMEGTUA+Da/w
 YrlqDl/oipkww==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 28 Dec 2026 16:49:36 +0100
Message-ID: <20261228154936.1181135-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226215147.1025381-1-giulio.benetti@benettiengineering.com>
References: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
 <20261226215147.1025381-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBFBD0hcTDbspa0vEOVWgmRo6xQhBB6Emmpk9z/RaMW3frkmNxpQ1qQQ+XdNsYxadC/ZC7pfqMoXWIlewJ5sB4YRSK2qBJIlkQB8hM5Egdqnr4nyafEw
 OUG+Ux97SX4S68t35wxGiASjRO2bdrghKwFbdDR2BDgf60EGaIB6tWzNwcJ6ZLhT3CS1rZriWd3IlkjiJ70jFj1vFyX0YhUfcjfHN3a4x+gYsvwLNIkrf0yS
 ctRRZ0av5uHSAvkKmbhgUytFlfHXBM9M9geTHqVPEiw9HMc9JfkUzm5EE6zTUfi6NXSpmmJMn06EAtSksdeTyQ==
Subject: Re: [Buildroot] [PATCH v2 16/19] configs/sipeed_licheepi_4a: bump
 Linux to 7.3.11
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Sorry, Thomas is right: 7.3 is a longterm kernel, so please ignore my
suggested rewording, your commit log is correct as is.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
