Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B995C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 16:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sjWAxIM2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LINiYsuX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A46BE40BBA;
	Sat, 12 Dec 2026 16:33:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YdmaGYWMspaM; Sat, 12 Dec 2026 16:33:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D604E40C51
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797093232;
	b=S1Adz6xsDM4qg1ppXpIrciV9o1eft50TVYB+uP/ihtvkxdG/85zMUYJiUyNdnhmba4x7
	 cT1qyQcq/BzWR11W6q5bq7yuuAhQVmoikaUg3zd1P5vAz8606G7GR7dhAu4ICrXhKspL/
	 isxBWo48a6X+yt6OsUKXQnEQ/j2CIc43yGvmctaDmUj4ZH91jCG13kzRIKze4KVwAeKxm
	 maPhQJCZmSlmP4b6riPqNEpq5FInRC0IOo0J+tRHXEw3iEFTp9DmcMV3mRojAu38Rih6L
	 NrA7P+CK60Qj6682za5/GJ5l/r48SMNNxIYDLLERJJzbPJWovsnYzbdS3yWghjrZMbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=v21ROktWpXgUv26RySRHXzq63XJwtxr4NJP/GRArYyY=;
	b=Ivw5nx+Ewq6E9y96FXXc/+VR95zRU3yoGqbMnTK7Nr7Njee+n6dwNshHHAT7OBO0HN3G
	 //ijbp0N1TQfg+s2NtlbGfgIuNPKR7C/C6xuyjViT3zu5G05zLlelMCP8+jTeP2E4FBsu
	 kWxcCiIQaODf68WLD1KTjwDwXxEYvWcI/cCmjao229oNyt1M1EOcZMKcynnUZOBwRa3Pm
	 BiAoTBiO2Z+ttljnM52apa9101NwUgJfK3bQWQsX/2ACiBm6pIOMAoJKDHqNkUSQbFBSh
	 //NjFHclCVLLsddrD61Wz8/KyIixgbNvveINoBMS9ytx5yzglC1NMbu5eIuCbxnLXUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797093231;
	bh=v21ROktWpXgUv26RySRHXzq63XJwtxr4NJP/GRArYyY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sjWAxIM2fuUTMFsKj6784tx0cRoWGIJkZ9OaR73wh/R4dwDKbC4+u21WQ1Wz/RWGN
	 Ab3dUbA+3FJMg1u6Oom6cwIVDzVaLES5goybw5NMZafN+5r2CrB0UAtmUhTRCIFzZ1
	 FZth0a8W8jS8YKQzUUBH9rYcj19LMVBNqWnrV+rPMP1TnnZq1Mhl+jVUIcrA+UgEjA
	 AYNnQNadG4qyBpHLCTUNYcyCF4ZTahzR6Jtykvf9GiHohsKJkhtEAtu+yhA3+3mbnp
	 wHc4/yTA4PgfcEyJxWUbL0sJ34mMf0Mh1TW8AM8x413cKukKJMlSer6/xU5UV6qbrj
	 rsN7UdLFLuxow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D604E40C51;
	Sat, 12 Dec 2026 16:33:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EC71778
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 813186061E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HjlL48cgvLUz for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 16:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4150A60626
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LINiYsuX
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4150A60626
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:42 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cQ2Wxos7HPJBKcQ2Wxbxqj; Sat, 12 Dec 2026 17:33:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797093220; bh=pw6NeMRo3lpwFI8MuRbW0kzNWnoQjvZNOaIK9EyiV8M=;
 h=From:To:Subject:Date:MIME-Version;
 b=LINiYsuXoGc+4cof6HCuwmuz5x2jWwGugygUl5TOsHi43XlIi5HvqfL/UGZh3ehI2
 5JGjjfqGJmdPtkSy44L/rNbWLiIYOpUShf+iygXGMn3RHPWs9Zt5DuYXqY/cEFtIIc
 ul68+8PT2zThVWMOOHqteZh6OUzdk4Swrvdtyt/P6n26Tl9TZKIsP02h99BUsXdkyQ
 IZJ920jBNCPDcZKgrjrz1re8oTPqr5KP5QbCa+mippxOgkCbza7KVKEeX9IO0+Dgf4
 LW3iRFoM+QzPLJvcAIvRa256QX7ttInS8L+GI1CxEOHmw2B3eoYNakugd0jHqdnlgK
 9NGrvHIKP14Lg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 17:33:37 +0100
Message-ID: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFmtHpZuAujSVtTPJ0naROhXGSrBERabwKn5QRytllD69B4fsA70wqbvcuQQics+tV7UfEjqPYbuG64U7WDmKM2qG3xi9ilx6hJbGjDuKGOC5k87SiQP
 ZJwPHMD1X/WtAzcEbvRfTQcaWXE/eD6/Lk7KzJqnZnNovM+yRKuhOnvxeilTmY3pOrIKURGO7Id73n5+neHDy5P0HbsshagZaPR9pLvVXnoo0euXLZDFMgEE
Subject: [Buildroot] [PATCH 0/3] Runtime tests for erlang-jiffy,
 minicom and python-libconf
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds runtime tests for three more packages I maintain:
erlang-jiffy, minicom and python-libconf.

It applies on top of the series "Runtime tests for at, dash, libnss,
nfs-utils, util-linux and vim", since both add lines to the same
DEVELOPERS entry:
https://patchwork.buildroot.org/project/buildroot/list/?series=2588

The erlang-jiffy test uses the armv7 builtin kernel, like the erlang
test, the other two use the armv5 builtin kernel. All of them pass
with support/testing/run-tests in the reference CI container
(utils/docker-run).

Giulio Benetti (3):
  support/testing: add erlang-jiffy runtime test
  support/testing: add minicom runtime test
  support/testing: add python-libconf runtime test

 DEVELOPERS                                    |  5 +++
 .../tests/package/sample_python_libconf.py    | 42 +++++++++++++++++++
 .../tests/package/test_erlang_jiffy.py        | 42 +++++++++++++++++++
 support/testing/tests/package/test_minicom.py | 40 ++++++++++++++++++
 .../rootfs-overlay/root/test.runscript        | 12 ++++++
 .../tests/package/test_python_libconf.py      | 11 +++++
 6 files changed, 152 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_libconf.py
 create mode 100644 support/testing/tests/package/test_erlang_jiffy.py
 create mode 100644 support/testing/tests/package/test_minicom.py
 create mode 100644 support/testing/tests/package/test_minicom/rootfs-overlay/root/test.runscript
 create mode 100644 support/testing/tests/package/test_python_libconf.py

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
