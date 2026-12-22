Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04C3606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G8e01EbI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fQZLKrhB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3DF760AA5;
	Tue, 22 Dec 2026 18:38:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 84u82RTjHL4O; Tue, 22 Dec 2026 18:38:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D3F3160A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964710;
	b=cPoV8FcTxQrA9RfsE5rD4xTdcm0cq/Q6dAHcMcoNco4JdQpUMVle4lmQn92jlhRR+a0w
	 29njXpOrc0+Q8UpGw5tq5ac3Xxx9H0agMAYUjWac+LlGPglgpE6rAL3eLisFOmdCdTB+5
	 QWRCto/xk2q7tnJaQCv/cSFpSqTsWKmqVYIsBYXEZ9ZjPc5ynYr0ES8RQA/0ZicqTLY67
	 BOCoKun7knjXe5EsY81sZBHqRv1IhgSI2BJXt/ANzK75oe0gY7hN1rEIVjjgXdjtYE8bh
	 vms57Ms9th8R0TBv52dgWhREligHSLy794iLC+W6kUvIsi6kz/Ckx/gcIIL7S06xPbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pyYM8FNH4Tqh+ugPcptRa+QqdHQdiLshfpbRWBWgews=;
	b=kiSZ5VCxZmCpJGCy109l5BgtqO5vtT7IWaPQfJpVkFiWx9wDyUpsCs0Ed6PUmrhqHglF
	 iZnmv7mGJXX3uFT6WLeJ904kLEtoV/1prW8mc4aI5HA7RVGP21TjdNtp3Uuyr3z6oFFG0
	 N4BLNoYjOl/HxUXO5yhAT+j9FHccCJ0+3T+UrAUJWIETCMt9xjmRFQLEh288tLMn/xhlc
	 cPRTN7LBB2h1phheJOo7kKra7vjdzLPD5FMYkvhNLLS2W2xIblnlRc3r8tIY2P44SWi0m
	 z/Xknvf+Z1Zg5m5Zo5NuWNmyad3CWDD+Nh+L0XWlOC0ItTaJOr9BGPIissTrhTq3hZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964709;
	bh=pyYM8FNH4Tqh+ugPcptRa+QqdHQdiLshfpbRWBWgews=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G8e01EbIALi7L+4N3uK9LQgvN1yPkPk8477K8Y+6BtCLl64KWzYPodxpfbHibRwyR
	 vNpPNHORQoWZr/lHMArvNusI5JQRZaDV+netr4GMUzwGQuXdd2hSMwGuslbiPhZABr
	 a0T1YkC7CVSYsP0iBRDKYyC8FcerEDUuJXeuErrf+6PlLyTkF027yIaLs4VMGqlljM
	 cvwnPxK6giz5wmOf3PCFw+ArsF4+D0/qZ7ZLdi8VdkMIfdxzqzLfBwIv99eEwRkU2S
	 hBZWkMOdYTs3YOg6JHID1NHOK/szVOa2qAer6HfCALXiqMbYgpt8MNNCdVljZBvIYU
	 IDpf/uorhjw8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3F3160A8A;
	Tue, 22 Dec 2026 18:38:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 59020352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 56B9180E78
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MOLhCUmgUCNP for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B3F0806A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fQZLKrhB
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6B3F0806A4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kixAVWP83fQg4kixTWxA; Tue, 22 Dec 2026 19:38:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964705; bh=hWHgp0gBYJPBFDXsdJQAeP5xQKL2MqlGm0dXhCJkruw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fQZLKrhB4QwXnyomXnl5RhPCLVXndoTb6mUhV9/qync1bfe1Wl4b7FUEzZZMmR5c3
 wbY25VUVrCRcPu0DAnyGoCE9CLyPvf6vRVVrks52ePhLfdIuiTotiV5S3U9IClgdBb
 n8UkPSh1Xi6uhWY4aM8zNc1xXAauYdbOY4oYJv4FI5QYRY/rV2JuXERA04ga/4Yp8n
 0XqXGwCQBXjIkL7Xwyg3CxjYM688dA7RWKOt4uI4knSj41vR0MMjPyo7fSykciLNm0
 6uFggc/9o7gT7L8CIAyzQevfWyTzuR0Lqik5JwyU/i3MjJ905sstemf/ZB8jnBKDqn
 cvpBw7pR+FXIw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: alexis.lothore@bootlin.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:24 +0100
Message-ID: <179796467184.2252777.1284882754013430769@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260210-python-packages-v1-2-6153f56421d4@bootlin.com>
References: <20260210-python-packages-v1-0-6153f56421d4@bootlin.com>
 <20260210-python-packages-v1-2-6153f56421d4@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIgWj182ext0TWamVzo9XmPwNP9m4bza+9uPFcr+fb7wxarPy1KlfhhLpIl5yka+xYd83cwTo2UxeJai5dbhE0L8Egw0JPFLxOD2CFvV+oiDHtuiMbJu
 jwXtnvVGP+bPROfWtrj9mET/i6MI2tDSxh8pqu6vPOF1qt8VrfbfQBY6FrF/CoYSacyCenWBjlsuDhuaFSTeAZwfp7Cc0Vm80cnLn0x4XRcmuxvhOy+6H8OL
 h1C4EJsvWe6OhyjR0ydWfAltWVEURYF6U1ABgOafH9s=
Subject: Re: [Buildroot] [PATCH 2/2] package/python-flask-socketio: new
 package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexis,

> +	select BR2_PACKAGE_PYTHON_GEVENT # runtime

Flask-SocketIO 5.6.0 lists Flask and python-socketio as its required
dependencies. Is there a reason to require gevent for all users? The
threading backend would allow this package to work on targets without
greenlet.

If gevent stays mandatory, please propagate the constraints discussed on
1/2. With just python-flask-socketio selected on x86-64 musl without
C++, olddefconfig warned about the unmet python-greenlet dependency.

> +socketio = SocketIO(app)

The submitted QEMU test passed. Could you check socketio.async_mode if
this is meant to test gevent? Constructing SocketIO alone can succeed
after falling back to another backend.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
