Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83D4606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ke9+JiqO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=edbyMT9Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC377607C5;
	Wed, 30 Dec 2026 12:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ntpryRc5nFDb; Wed, 30 Dec 2026 12:50:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B67C7608AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634986;
	b=BYFhSxe57rL7Kg8Z089FGph5jPFqkfeszrJtp4mS+3yWhhJBv5QZeLqgkFU5E4Fz5nXA
	 VTA0lLhYuESXTjGjWMz+Tqf/Y0nibblK6i151zAbXnsiS7jZsGribfsCJ92VHMWFigzUj
	 tK2gSXLmh8HJWtSUJTuCQym8eTU8H3u0A6wc5e57wfy9Kp+26Ylv8K0FJMA//BoNYcrF3
	 +JtvucAtapsHNINJb8IEWFxzkG054GgpWYIY1KooTL0mhGQMof2nfrZYIrvmMIAZYD2Tu
	 mTSInho4ZlqDHEdSwBg11qXwfYwNwE/f978cgNLi+h7KvAn6NitT6IyAz1bhAQRUY6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MjAIOSg8o7rj1jfdGC6GFmoUrjwlihn/OlCOb9R0KvI=;
	b=SOkrJWikK06zSEs41nlCPP/QdCJf0Tm61GuehQIu0aertfCnladXBibqktGCFofRZL95
	 t8QFvHiHlbBlJBT24RX7oHSL6nB+BeLohxauW97t1zMRwiVyn7O6Cqdk0Os47rTQA3MF8
	 YCBDVd+EScsRmWMKY7w0aZC0glIKMGYdctqPGdMMsJlt9W+R1Ti0KJtlcjnZS4wc//iC4
	 5skFzKLI2zWNoli1lpInd3VoDBPT7tBu1ztnWgNCn5MUD2FMue+XSPUfR9o8SCch8lhqb
	 YQLVotaa7JJwSfYIUI57MmCQM0DTIQOCmC269G4EcLaWvIlPoH6huCxQQId2RBlEImA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634986;
	bh=MjAIOSg8o7rj1jfdGC6GFmoUrjwlihn/OlCOb9R0KvI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ke9+JiqOX0SnR6SvdV34w2ZifgDApf+wzKW27ZJQMGqgp8bLHzf6Zm3d2kiLrRTWU
	 PvHChdLmDjc96BSPgVxo9ZFZTIWi5lCmICXFKwdFJBYt+/xIoSFU0pCLZ+IvIJy6M/
	 dOW5E6s3rNwECyMjSsGqWFhn1cX8xpG2vxS5Qq6KgFHbDQlcV1/7iG8wU1DEJs/Weh
	 95yTJUXuOdxox/2srIIat/GVAVfeDMNYO4YQKjj7/WxS6bxynxKgjkKide9r4AJqKW
	 O02+rVxzCf0qKdOp9+1srrIXRcJbAwD7nv8lNl/LQwre0ma1Gtz8ewpaK45vkjLZK7
	 d439mPY7uPdYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B67C7608AE;
	Wed, 30 Dec 2026 12:49:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F26221A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F0358809C1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mbgksTyRbhd9 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C275F80962
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=edbyMT9Z
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C275F80962
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:40 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso4050473f8f.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634978; x=1799239778;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PDPELWdsJqQZ+fGP5dxPTAxmfrznPPJy9Ln1EdyWAvU=;
 b=edbyMT9Z86jvnGBJRf+m9UM2aIofRgDfFoeOu8HsIu4L+5kTHrKoCaRNqQEtm/koal
 n5Y0AcTA6rcaJkjWLPHjel2/t73hXbTOJi6lLlffu7zgMXh2Pch2Gvcd2S3cGpb1Kp3U
 DJPo1lFhR1S/jSauSCKzV5dicdTQsU7BbpYck=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634978; x=1799239778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PDPELWdsJqQZ+fGP5dxPTAxmfrznPPJy9Ln1EdyWAvU=;
 b=uGhH5WO6IdIkCh1hDRfmMNs85vfSbyOMTB+miciBxbMEa/e7PWNJS8/eKXthN4peF5
 d/h9VYYgBDbVGdJaBVUiEY/PtPgsL5QIicIzTWEUKgfG9TIphpdxrHZTilRoCzDjq/8D
 Gi5isXb3spMWQXNIFcnG9Lz+Mey6w4F0IzDfPmuZ5ZaZGBPgjA+7dcq+ZASe1B9PNR8U
 AMnupkV5RVwA5IKbnqPJamKRzsDA5MOpdH24RMtqjh2P4vd5SkcRlpnc20O1sz56stwl
 xp29K0EQawZn/xoeaJIoLrA0OWhlCvWprI11xLqHD59CyZp1aM/s/qzMnLVzlAGC+ZJn
 K/Rw==
X-Gm-Message-State: AB4q+uE4gEuV7gUrtmG0NwtVCISHlc8R0Nckgwd0lS2l73khoxmrbBpD
 a4FouxbAdgrdujd9knUwpQBWWLO5tKELZvKBzQCJ7dLZZ42WI26QTxT4sLXeqxgdWGR/AISxJHB
 5WJ5URBg=
X-Gm-Gg: AZFdTZcNkssKAmiWiKRK6nTYhNhDeWEofBIl0/Or/JG3YFRAhUNDUMBAfOoue53MrpM
 p8qAVY2YcJ7ZwqAiJ6xtJoEgB6MEmxhyGR86ZZdadawg/h0PNKF6CIh1YzeRA4ofyYnGcIJKx3U
 pGtqLcEKp58CBwtsP6eG9HwEVGTgue8DMrJam9jW2GcllUSm5W20xOL+05D4NUo9gpuIA75wVO4
 u6H7BCjAjTF98PRtUzvZ5lFQascjkputMEJJXegAQ3bJBiVSZYDfyx9jeH3eIyGZLIaGxBYbhqK
 /ak08VO067u4ZPcQ/hrEPgeWFAh62TkOryApVt2Mo/FhXWrCtw8PEeS8ccHMwp+Zzkke7i6PlR5
 7j25ZTHRFqIg5ByWIgjvvoeYpCJOm8BD7We2T4OGbgeZiXfP2WMn29O3AG7gBS94p6/OgMa851b
 LO8rzbC5jeEjvkgjNnnEBxRVATtZptjXG3KWXOrBVxlkrG1cKpXn3D6jv6ToZmvKN5iLzqwrWCq
 z44p34ZbfbjThZw7TDJnMpTeZY5AHFYl84dWM0kq22nnYAtokja207a9HYRaRU0xcMgzUryioWZ
 xi3MHrbKGrIt1p/EnDpupWYnpJ8F6GYPEOs7hPbpTPGc42+QllzBXmREBrqp32g2nzcM8R9v/Hd
 WyyRwV3f32bQdJNpqbRex9SE9i63GOa51IM5szaipfwp3IGKwA+4nYfhFnhxeQjVjh2fbkpIq/7
 PS6/MUpEYfC4YLECV/0TfJ
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdcf8abc58mr428353385e9.14.1798634978524; 
 Wed, 30 Dec 2026 04:49:38 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:37 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:26 +0100
Message-ID: <20261230124832.885341-29-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 28/29] sstate-cache: drop VM caches before
 benchmark phases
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

Add an opt-in --drop-caches option to sstate-bench.sh that syncs and
drops Linux filesystem page/dentry/inode caches before every timed
phase. This prevents cache warmth from earlier benchmark phases from
biasing later phases. A --drop-caches-cmd option allows using a custom
drop command when the benchmark is not run with root privileges.

Forward both options through sstate-bench-suite.py, record the setting
in benchmark metadata, document it and extend the dry-run tests.

Suggested-By: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/sstate-cache-support.adoc | 14 ++++++--
 support/scripts/sstate-bench-suite.py | 11 ++++++
 support/scripts/sstate-bench.sh       | 49 +++++++++++++++++++++++++++
 support/scripts/sstate-cache-test.sh  |  6 ++++
 4 files changed, 78 insertions(+), 2 deletions(-)

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 3e9592ab03..afafd10b53 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -496,6 +496,15 @@ statistics. By default they are removed to save disk space; logs, timing
 and results remain.
 +--baseline results.json+:: Include a comparison against a previous
 benchmark result in the generated report.
++--drop-caches+:: Sync and drop Linux filesystem caches before every timed
+phase by writing +3+ to +/proc/sys/vm/drop_caches+. This avoids page,
+dentry and inode cache warmth from one phase affecting later phases, so
+all configurations start on equal terms. It requires root or
+passwordless sudo; the benchmark fails rather than silently skipping the
+drop.
++--drop-caches-cmd CMD+:: Use a custom command to drop filesystem caches
+instead of the default +/proc/sys/vm/drop_caches+ write. The command is
+run with +sh -c+ after +sync+. Implies +--drop-caches+.
 +--dry-run+:: Validate arguments and print the planned phases without
 creating the work directory or running any build.
 
@@ -584,8 +593,9 @@ $ support/scripts/sstate-bench-suite.py \
 
 The suite forwards benchmark options to each group invocation:
 +--scenarios+, +--jobs+, +--dl-dir+, +--make-arg+, +--repeat+,
-+--keep-outputs+, +--no-prefetch+, +--min-free-gb+, +--allow-tmp+ and
-+--baseline+. Use +--preflight-json FILE+ to reuse an earlier preflight
++--keep-outputs+, +--no-prefetch+, +--min-free-gb+, +--allow-tmp+,
++--drop-caches+, +--drop-caches-cmd+ and +--baseline+.
+Use +--preflight-json FILE+ to reuse an earlier preflight
 analysis instead of regenerating configs. Completed groups have a
 +results.json+ and are skipped on a later run; use +--force+ to clean and
 rerun group outputs. +--dry-run+ performs preflight and selection, writes
diff --git a/support/scripts/sstate-bench-suite.py b/support/scripts/sstate-bench-suite.py
index 47736b45d0..1a1bda2e8e 100755
--- a/support/scripts/sstate-bench-suite.py
+++ b/support/scripts/sstate-bench-suite.py
@@ -332,6 +332,10 @@ def bench_command(group, variants, group_work, group_results, args):
         cmd.extend(["--min-free-gb", str(args.min_free_gb)])
     if args.allow_tmp:
         cmd.append("--allow-tmp")
+    if args.drop_caches:
+        cmd.append("--drop-caches")
+    if args.drop_caches_cmd:
+        cmd.extend(["--drop-caches-cmd", args.drop_caches_cmd])
     if args.baseline:
         cmd.extend(["--baseline", args.baseline])
     return cmd
@@ -704,6 +708,10 @@ def main(argv):
     parser.add_argument("--no-prefetch", action="store_true")
     parser.add_argument("--min-free-gb", type=int, default=None)
     parser.add_argument("--allow-tmp", action="store_true")
+    parser.add_argument("--drop-caches", action="store_true",
+                        help="Drop filesystem caches before every timed phase")
+    parser.add_argument("--drop-caches-cmd", default="",
+                        help="Custom cache-drop command (implies --drop-caches)")
     parser.add_argument("--baseline", default="")
     parser.add_argument("--force", action="store_true",
                         help="Rerun/overwrite managed group directories")
@@ -711,6 +719,8 @@ def main(argv):
                         help="Run preflight/selection and print the plan")
     args = parser.parse_args(argv)
 
+    if args.drop_caches_cmd:
+        args.drop_caches = True
     if args.max_group_size < 2:
         die("--max-group-size must be at least 2")
     if args.selection is None:
@@ -881,6 +891,7 @@ def main(argv):
         "work_dir": work_dir,
         "results_dir": results_dir,
         "scenarios": args.scenarios,
+        "drop_caches": "yes" if args.drop_caches else "no",
         "preflight_json": preflight_path,
     }
     suite = {
diff --git a/support/scripts/sstate-bench.sh b/support/scripts/sstate-bench.sh
index 4076fdb25b..bed31ba523 100755
--- a/support/scripts/sstate-bench.sh
+++ b/support/scripts/sstate-bench.sh
@@ -49,6 +49,11 @@ Options:
                            before starting (default: 5; 0 disables).
   --allow-tmp              Allow work/cache/results/dl paths under /tmp or
                            /dev/shm. Refused by default to avoid tmpfs use.
+  --drop-caches            Sync and drop Linux filesystem caches before
+                           every timed phase using /proc/sys/vm/drop_caches.
+                           Requires root or passwordless sudo.
+  --drop-caches-cmd CMD    Custom command to drop caches when --drop-caches
+                           is enabled (run with sh -c after sync).
   --baseline results.json  Compare against a previous results.json.
   --dry-run                Validate inputs and print planned phases only.
   -h, --help               Show this help.
@@ -104,6 +109,8 @@ KEEP_OUTPUTS=0
 NO_PREFETCH=0
 MIN_FREE_GB=5
 ALLOW_TMP=0
+DROP_CACHES=0
+DROP_CACHES_CMD=""
 BASELINE=""
 DRY_RUN=0
 declare -a VARIANT_SPECS=()
@@ -147,6 +154,12 @@ while [ $# -gt 0 ]; do
             MIN_FREE_GB="$2"; shift 2 ;;
         --allow-tmp)
             ALLOW_TMP=1; shift ;;
+        --drop-caches)
+            DROP_CACHES=1; shift ;;
+        --drop-caches-cmd)
+            [ $# -ge 2 ] || die "--drop-caches-cmd requires an argument"
+            DROP_CACHES=1
+            DROP_CACHES_CMD="$2"; shift 2 ;;
         --baseline)
             [ $# -ge 2 ] || die "--baseline requires an argument"
             BASELINE="$2"; shift 2 ;;
@@ -338,6 +351,9 @@ print_dry_run_plan() {
             done
         fi
     done
+    if [ "$DROP_CACHES" -eq 1 ]; then
+        echo "[dry-run] drop-caches: enabled before every timed phase (${DROP_CACHES_CMD:-default /proc/sys/vm/drop_caches})"
+    fi
     echo "[dry-run] planned commands: make defconfig + merge BR2_SSTATE_CACHE fragment + olddefconfig; make -j$JOBS; sstate-stats --format json; sstate-bench-report.py"
     if [ "$NO_PREFETCH" -eq 0 ]; then
         echo "[dry-run] prefetch: make source for each variant into $DL_DIR (untimed)"
@@ -407,6 +423,16 @@ meta_line "jobs" "$JOBS"
 meta_line "scenarios" "$SCENARIO_LIST"
 meta_line "variants" "$variant_meta"
 meta_line "repeat" "$REPEAT"
+if [ "$DROP_CACHES" -eq 1 ]; then
+    meta_line "drop_caches" "yes"
+    if [ -n "$DROP_CACHES_CMD" ]; then
+        meta_line "drop_caches_cmd" "custom"
+    else
+        meta_line "drop_caches_cmd" "default"
+    fi
+else
+    meta_line "drop_caches" "no"
+fi
 
 make_defconfig() {
     local out="$1" defconfig="$2" logfile="$3"
@@ -453,6 +479,28 @@ prepare_phase_output() {
     fi
 }
 
+drop_filesystem_caches() {
+    local phase="$1"
+    [ "$DROP_CACHES" -eq 1 ] || return 0
+    log "dropping filesystem caches before phase $phase"
+    sync
+    if [ -n "$DROP_CACHES_CMD" ]; then
+        if ! sh -c "$DROP_CACHES_CMD"; then
+            die "failed to drop filesystem caches using --drop-caches-cmd"
+        fi
+    elif [ -w /proc/sys/vm/drop_caches ]; then
+        if ! printf '3\n' > /proc/sys/vm/drop_caches; then
+            die "failed to write /proc/sys/vm/drop_caches"
+        fi
+    elif command -v sudo >/dev/null 2>&1; then
+        if ! sudo -n sh -c 'printf "3\n" > /proc/sys/vm/drop_caches'; then
+            die "cannot drop filesystem caches: passwordless sudo is unavailable; run as root or pass --drop-caches-cmd"
+        fi
+    else
+        die "cannot drop filesystem caches: /proc/sys/vm/drop_caches requires root; run as root or pass --drop-caches-cmd"
+    fi
+}
+
 run_timed_phase() {
     local variant="$1" mode="$2" repeat="$3" defconfig="$4" out="$5" \
         cache="$6" use_sstate="$7" phase="$8"
@@ -472,6 +520,7 @@ run_timed_phase() {
     fi
     cmd+=(-j"$JOBS" SSTATE_TIMING=1 SSTATE_TIMING_LOG="$timing_tsv")
 
+    drop_filesystem_caches "$phase"
     log "phase $phase ($mode/$variant) start"
     local start end duration rc
     start=$(date +%s.%N)
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index 5b0fe534fa..e5956f9f32 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -675,6 +675,7 @@ test_sstate_bench() {
         --variant pro=sstate-cache-test_defconfig \
         --work-dir "$work" \
         --scenarios no-sstate,cold,shared,warm,warm-clean \
+        --drop-caches --drop-caches-cmd true \
         --allow-tmp --dry-run)
     if [ -e "$work" ]; then
         fail "sstate-bench --dry-run created the work directory"
@@ -689,6 +690,8 @@ test_sstate_bench() {
         || fail "sstate-bench dry-run did not plan warm phase"
     printf '%s\n' "$dry" | grep -q 'phase warm-clean-base:' \
         || fail "sstate-bench dry-run did not plan warm-clean phase"
+    printf '%s\n' "$dry" | grep -q 'drop-caches: enabled before every timed phase' \
+        || fail "sstate-bench dry-run did not report cache-drop configuration"
     pass "sstate-bench dry-run prints the complete scenario plan without touching disk"
 
     if "$BENCH_SCRIPT" --variant base=sstate-cache-test_defconfig \
@@ -833,10 +836,13 @@ test_sstate_bench_suite() {
         --preflight-json "$tmp/dry/results/preflight.json" \
         --group custom=a,b \
         --work-dir "$tmp/custom" \
+        --drop-caches --drop-caches-cmd true \
         --allow-tmp --dry-run > "$tmp/custom.log" 2>&1 \
         || fail "sstate-bench-suite explicit-group dry-run failed"
     grep -q 'custom: a -> b' "$tmp/custom.log" \
         || fail "sstate-bench-suite did not honor explicit group"
+    grep -q -- '--drop-caches --drop-caches-cmd true' "$tmp/custom.log" \
+        || fail "sstate-bench-suite did not forward cache-drop options"
     python3 - "$tmp/custom/results/selection.json" <<'PY'
 import json
 import sys
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
